param(
  [Parameter(Mandatory=$true)]
  [string]$ProjectPath,

  [switch]$Force,

  [switch]$AddAgentGate
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false, $true)

function Read-Utf8([string]$Path) {
  return [System.IO.File]::ReadAllText($Path, $utf8NoBom)
}

function Write-Utf8([string]$Path, [string]$Content) {
  [System.IO.File]::WriteAllText($Path, $Content, $utf8NoBom)
}

function Get-TreeHashes([string]$Root) {
  return @(Get-ChildItem -LiteralPath $Root -Recurse -File | Sort-Object FullName | ForEach-Object {
    [pscustomobject]@{
      path = $_.FullName.Substring($Root.Length).TrimStart("\", "/")
      sha256 = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash
    }
  })
}

function Assert-ValidSkill([string]$Root) {
  $required = @("SKILL.md", "agents\openai.yaml")
  foreach ($relative in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root $relative) -PathType Leaf)) {
      throw "Invalid Rubik kit: required file '$relative' is missing from '$Root'."
    }
  }
  $skillText = Read-Utf8 (Join-Path $Root "SKILL.md")
  if ($skillText -notmatch "(?s)\A---\r?\n(?<frontmatter>.*?)\r?\n---") {
    throw "Invalid Rubik kit: SKILL.md frontmatter is missing or malformed."
  }
  if ($Matches.frontmatter -notmatch "(?m)^name:\s*rubik-thinking\s*$") {
    throw "Invalid Rubik kit: SKILL.md must declare name: rubik-thinking."
  }
}

function New-UniqueBackupPath([string]$BackupRoot) {
  do {
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss-fff"
    $suffix = [guid]::NewGuid().ToString("N").Substring(0, 8)
    $candidate = Join-Path $BackupRoot "rubik-thinking-$stamp-$suffix"
  } while (Test-Path -LiteralPath $candidate)
  return $candidate
}

$repoRoot = Split-Path $PSScriptRoot
$source = Join-Path $repoRoot "rubik-thinking"
Assert-ValidSkill $source
$project = (Resolve-Path -LiteralPath $ProjectPath).Path
$agentsRoot = Join-Path $project ".agents"
$skillsRoot = Join-Path $agentsRoot "skills"
$destination = Join-Path $skillsRoot "rubik-thinking"
$stateRoot = Join-Path $agentsRoot "skill-install-state"
$receiptPath = Join-Path $stateRoot "rubik-thinking.json"

if ((Test-Path -LiteralPath $destination) -and -not $Force) {
  throw "A rubik-thinking skill already exists at '$destination'. Re-run with -Force to create an external backup and replace it."
}

$agentsPath = Join-Path $project "AGENTS.md"
$originalAgentsBytes = $null
$newAgentsText = $null
if ($AddAgentGate) {
  $beginMarker = "<!-- rubik-thinking:begin -->"
  $endMarker = "<!-- rubik-thinking:end -->"
  $snippet = Read-Utf8 (Join-Path $repoRoot "AGENTS.rubik-snippet.md")
  if (Test-Path -LiteralPath $agentsPath) {
    $originalAgentsBytes = [System.IO.File]::ReadAllBytes($agentsPath)
    $existing = Read-Utf8 $agentsPath
    $beginCount = ([regex]::Matches($existing, [regex]::Escape($beginMarker))).Count
    $endCount = ([regex]::Matches($existing, [regex]::Escape($endMarker))).Count
    if ($beginCount -ne $endCount -or $beginCount -gt 1) {
      throw "AGENTS.md has malformed or duplicate Rubik markers. Repair them manually before installation."
    }
    if ($beginCount -eq 1) {
      $pattern = "(?s)" + [regex]::Escape($beginMarker) + ".*?" + [regex]::Escape($endMarker)
      $newAgentsText = [regex]::Replace($existing, $pattern, $snippet.TrimEnd(), 1)
    } else {
      $separator = if ($existing.EndsWith("`n")) { "`r`n" } else { "`r`n`r`n" }
      $newAgentsText = $existing + $separator + $snippet.TrimEnd() + "`r`n"
    }
  } else {
    $newAgentsText = $snippet
  }
}

New-Item -ItemType Directory -Force -Path $skillsRoot, $stateRoot | Out-Null
$stage = Join-Path $skillsRoot (".rubik-stage-" + [guid]::NewGuid().ToString("N"))
$backup = $null
$installed = $false
try {
  Copy-Item -LiteralPath $source -Destination $stage -Recurse
  Assert-ValidSkill $stage
  $sourceHashes = Get-TreeHashes $source
  $stageHashes = Get-TreeHashes $stage
  if ((Compare-Object ($sourceHashes | ForEach-Object { "$($_.path)|$($_.sha256)" }) ($stageHashes | ForEach-Object { "$($_.path)|$($_.sha256)" })).Count -ne 0) {
    throw "Staged Rubik skill failed hash verification."
  }

  if (Test-Path -LiteralPath $destination) {
    $backupRoot = Join-Path $agentsRoot "skill-backups"
    New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
    $backup = New-UniqueBackupPath $backupRoot
    Move-Item -LiteralPath $destination -Destination $backup
    if (Test-Path -LiteralPath $receiptPath) {
      Copy-Item -LiteralPath $receiptPath -Destination (Join-Path $backup ".install-receipt.json")
    }
  }

  Move-Item -LiteralPath $stage -Destination $destination
  $installed = $true
  if ($AddAgentGate) {
    Write-Utf8 $agentsPath $newAgentsText
  }
  $receipt = [pscustomobject]@{
    schema = 1
    installed_at = (Get-Date).ToUniversalTime().ToString("o")
    destination = $destination
    files = Get-TreeHashes $destination
  }
  Write-Utf8 $receiptPath ($receipt | ConvertTo-Json -Depth 5)
} catch {
  if (Test-Path -LiteralPath $stage) {
    Remove-Item -LiteralPath $stage -Recurse -Force
  }
  if ($installed -and (Test-Path -LiteralPath $destination)) {
    Remove-Item -LiteralPath $destination -Recurse -Force
  }
  if ($backup -and (Test-Path -LiteralPath $backup) -and -not (Test-Path -LiteralPath $destination)) {
    Move-Item -LiteralPath $backup -Destination $destination
  }
  if ($AddAgentGate) {
    if ($null -ne $originalAgentsBytes) {
      [System.IO.File]::WriteAllBytes($agentsPath, $originalAgentsBytes)
    } elseif (Test-Path -LiteralPath $agentsPath) {
      Remove-Item -LiteralPath $agentsPath -Force
    }
  }
  throw
}

if ($backup) {
  Write-Host "Backed up the existing skill to: $backup"
}
Write-Host "Installed repo-scoped Rubik skill in: $destination"
if ($AddAgentGate) {
  Write-Host "Added the optional Rubik gate to: $agentsPath"
} else {
  Write-Host "Skipped AGENTS.md injection. Use -AddAgentGate only when a persistent project gate is intentional."
}
Write-Host "Restart Codex if the skill does not appear, then check /skills."
