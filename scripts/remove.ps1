param(
  [Parameter(Mandatory=$true)]
  [string]$ProjectPath,

  [switch]$Force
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

function New-UniqueBackupPath([string]$BackupRoot) {
  do {
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss-fff"
    $suffix = [guid]::NewGuid().ToString("N").Substring(0, 8)
    $candidate = Join-Path $BackupRoot "rubik-thinking-uninstall-$stamp-$suffix"
  } while (Test-Path -LiteralPath $candidate)
  return $candidate
}

$project = (Resolve-Path -LiteralPath $ProjectPath).Path
$agentsRoot = Join-Path $project ".agents"
$destination = Join-Path $agentsRoot "skills\rubik-thinking"
$receiptPath = Join-Path $agentsRoot "skill-install-state\rubik-thinking.json"

if (Test-Path -LiteralPath $destination) {
  $safeToRemove = $false
  if (Test-Path -LiteralPath $receiptPath -PathType Leaf) {
    $receipt = Read-Utf8 $receiptPath | ConvertFrom-Json
    $expected = @($receipt.files | ForEach-Object { "$($_.path)|$($_.sha256)" })
    $actual = @(Get-TreeHashes $destination | ForEach-Object { "$($_.path)|$($_.sha256)" })
    $safeToRemove = (Compare-Object $expected $actual).Count -eq 0
  }
  if (-not $safeToRemove -and -not $Force) {
    throw "Refusing to remove an unowned or modified Rubik skill at '$destination'. Re-run with -Force to create a verified recovery backup first."
  }
  if (-not $safeToRemove) {
    $backupRoot = Join-Path $agentsRoot "skill-backups"
    New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
    $backup = New-UniqueBackupPath $backupRoot
    Copy-Item -LiteralPath $destination -Destination $backup -Recurse
    $originalHashes = Get-TreeHashes $destination
    $backupHashes = Get-TreeHashes $backup
    if ((Compare-Object ($originalHashes | ForEach-Object { "$($_.path)|$($_.sha256)" }) ($backupHashes | ForEach-Object { "$($_.path)|$($_.sha256)" })).Count -ne 0) {
      Remove-Item -LiteralPath $backup -Recurse -Force
      throw "Recovery backup verification failed; the installed skill was not removed."
    }
    Write-Host "Backed up the modified skill to: $backup"
  }
  Remove-Item -LiteralPath $destination -Recurse -Force
  if (Test-Path -LiteralPath $receiptPath) {
    Remove-Item -LiteralPath $receiptPath -Force
  }
  Write-Host "Removed: $destination"
} else {
  Write-Host "Rubik skill was not found in this project."
}

$agentsPath = Join-Path $project "AGENTS.md"
$beginMarker = "<!-- rubik-thinking:begin -->"
$endMarker = "<!-- rubik-thinking:end -->"
if (Test-Path -LiteralPath $agentsPath) {
  $existing = Read-Utf8 $agentsPath
  $beginCount = ([regex]::Matches($existing, [regex]::Escape($beginMarker))).Count
  $endCount = ([regex]::Matches($existing, [regex]::Escape($endMarker))).Count
  if ($beginCount -ne $endCount -or $beginCount -gt 1) {
    throw "AGENTS.md has malformed or duplicate Rubik markers. The skill was removed, but AGENTS.md was left unchanged for manual repair."
  }
  if ($beginCount -eq 1) {
    $pattern = "(?s)\r?\n?" + [regex]::Escape($beginMarker) + ".*?" + [regex]::Escape($endMarker) + "\r?\n?"
    $updated = [regex]::Replace($existing, $pattern, "`r`n", 1).TrimEnd()
    if ($updated) {
      Write-Utf8 $agentsPath ($updated + "`r`n")
    } else {
      Remove-Item -LiteralPath $agentsPath -Force
    }
    Write-Host "Removed the Rubik gate from: $agentsPath"
  }
}
