$ErrorActionPreference = "Stop"
$kit = Split-Path $PSScriptRoot
$install = Join-Path $kit "scripts\install.ps1"
$remove = Join-Path $kit "scripts\remove.ps1"
$restore = Join-Path $kit "scripts\restore.ps1"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false, $true)
$root = Join-Path ([IO.Path]::GetTempPath()) ("rubik-release-tests-" + [guid]::NewGuid().ToString("N"))
$results = [System.Collections.Generic.List[object]]::new()

function Test-Case([string]$Name, [scriptblock]$Body) {
  try {
    & $Body
    $results.Add([pscustomobject]@{ name = $Name; passed = $true; error = "" })
  } catch {
    $results.Add([pscustomobject]@{ name = $Name; passed = $false; error = $_.Exception.Message })
  }
}

function Assert([bool]$Condition, [string]$Message) {
  if (-not $Condition) { throw $Message }
}

New-Item -ItemType Directory -Path $root | Out-Null
try {
  $persianPath = ([string][char]0x0645) + ([char]0x0633) + ([char]0x06CC) + ([char]0x0631) + " with space"
  $persianText = ([string][char]0x0642) + ([char]0x0627) + ([char]0x0646) + ([char]0x0648) + ([char]0x0646)
  $project = Join-Path $root $persianPath
  New-Item -ItemType Directory -Path $project | Out-Null
  [IO.File]::WriteAllText((Join-Path $project "AGENTS.md"), ($persianText + "`r`n"), $utf8NoBom)

  Test-Case "install preserves UTF-8 user content" {
    & $install -ProjectPath $project -AddAgentGate
    $text = [IO.File]::ReadAllText((Join-Path $project "AGENTS.md"), $utf8NoBom)
    Assert ($text.Contains($persianText)) "Persian content changed."
    $snippet = [IO.File]::ReadAllText((Join-Path $kit "AGENTS.rubik-snippet.md"), $utf8NoBom)
    Assert ($text.Contains($snippet.TrimEnd())) "Rubik project instructions changed during installation."
    foreach ($file in @("SKILL.md", "agents\openai.yaml")) {
      $expected = Get-FileHash -LiteralPath (Join-Path $kit "rubik-thinking\$file")
      $actual = Get-FileHash -LiteralPath (Join-Path $project ".agents\skills\rubik-thinking\$file")
      Assert ($expected.Hash -eq $actual.Hash) "Installed $file differs from the source."
    }
  }

  Test-Case "reinstall without Force is non-destructive" {
    $before = (Get-FileHash (Join-Path $project ".agents\skills\rubik-thinking\SKILL.md") -Algorithm SHA256).Hash
    $failed = $false
    try { & $install -ProjectPath $project } catch { $failed = $true }
    $after = (Get-FileHash (Join-Path $project ".agents\skills\rubik-thinking\SKILL.md") -Algorithm SHA256).Hash
    Assert $failed "Reinstall unexpectedly succeeded."
    Assert ($before -eq $after) "Existing skill changed."
  }

  Test-Case "rapid forced installs create unique flat backups" {
    & $install -ProjectPath $project -Force
    & $install -ProjectPath $project -Force
    $backups = @(Get-ChildItem (Join-Path $project ".agents\skill-backups") -Directory -Filter "rubik-thinking-*")
    Assert ($backups.Count -eq 2) "Expected two backups."
    Assert (@($backups | Where-Object { Test-Path (Join-Path $_.FullName "rubik-thinking") }).Count -eq 0) "Backup was nested."
  }

  Test-Case "modified skill removal is refused" {
    [IO.File]::WriteAllText((Join-Path $project ".agents\skills\rubik-thinking\personal.txt"), "mine", $utf8NoBom)
    $failed = $false
    try { & $remove -ProjectPath $project } catch { $failed = $true }
    Assert $failed "Modified skill was removed without Force."
    Assert (Test-Path (Join-Path $project ".agents\skills\rubik-thinking\personal.txt")) "User file was lost."
  }

  Test-Case "forced removal creates verified recovery backup" {
    $countBefore = @(Get-ChildItem (Join-Path $project ".agents\skill-backups") -Directory).Count
    & $remove -ProjectPath $project -Force
    $countAfter = @(Get-ChildItem (Join-Path $project ".agents\skill-backups") -Directory).Count
    Assert ($countAfter -eq $countBefore + 1) "Recovery backup was not created."
    Assert (-not (Test-Path (Join-Path $project ".agents\skills\rubik-thinking"))) "Skill was not removed."
  }

  Test-Case "uninstall is idempotent" {
    & $remove -ProjectPath $project
    Assert (-not (Test-Path (Join-Path $project ".agents\skills\rubik-thinking"))) "Skill reappeared."
  }

  Test-Case "malformed marker fails without rewriting AGENTS.md" {
    [IO.File]::WriteAllText((Join-Path $project "AGENTS.md"), ($persianText + "`r`n<!-- rubik-thinking:begin -->`r`n"), $utf8NoBom)
    $before = [IO.File]::ReadAllBytes((Join-Path $project "AGENTS.md"))
    $failed = $false
    try { & $install -ProjectPath $project -AddAgentGate } catch { $failed = $true }
    $after = [IO.File]::ReadAllBytes((Join-Path $project "AGENTS.md"))
    Assert $failed "Malformed marker was accepted."
    Assert ([Convert]::ToBase64String($before) -eq [Convert]::ToBase64String($after)) "AGENTS.md changed after failure."
  }

  Test-Case "incomplete source fails before project mutation" {
    $brokenKit = Join-Path $root "broken-kit"
    New-Item -ItemType Directory -Path (Join-Path $brokenKit "rubik-thinking\agents") -Force | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $brokenKit "scripts") | Out-Null
    Copy-Item $install (Join-Path $brokenKit "scripts\install.ps1")
    [IO.File]::WriteAllText((Join-Path $brokenKit "rubik-thinking\agents\openai.yaml"), "interface: { display_name: Rubik }", $utf8NoBom)
    $target = Join-Path $root "incomplete-target"
    New-Item -ItemType Directory $target | Out-Null
    $failed = $false
    try { & (Join-Path $brokenKit "scripts\install.ps1") -ProjectPath $target } catch { $failed = $true }
    Assert $failed "Incomplete source was accepted."
    Assert (-not (Test-Path (Join-Path $target ".agents"))) "Project was mutated before validation."
  }

  Test-Case "backup restore refuses active overwrite and restores when empty" {
    [IO.File]::WriteAllText((Join-Path $project "AGENTS.md"), ($persianText + "`r`n"), $utf8NoBom)
    & $install -ProjectPath $project
    & $install -ProjectPath $project -Force
    $backup = Get-ChildItem (Join-Path $project ".agents\skill-backups") -Directory |
      Where-Object Name -Like "rubik-thinking-*" | Select-Object -First 1
    $failed = $false
    try { & $restore -ProjectPath $project -BackupPath $backup.FullName } catch { $failed = $true }
    Assert $failed "Restore overwrote an active skill."
    & $remove -ProjectPath $project
    & $restore -ProjectPath $project -BackupPath $backup.FullName
    Assert (Test-Path (Join-Path $project ".agents\skills\rubik-thinking\SKILL.md")) "Backup was not restored."
    & $remove -ProjectPath $project
    Assert (-not (Test-Path (Join-Path $project ".agents\skills\rubik-thinking"))) "Restored owned skill could not be removed normally."
  }
} finally {
  $results | ConvertTo-Json -Depth 4
  if (Test-Path -LiteralPath $root) {
    $resolved = (Resolve-Path -LiteralPath $root).Path
    if ($resolved -ne [IO.Path]::GetFullPath($root)) { throw "Unexpected test directory." }
    Remove-Item -LiteralPath $resolved -Recurse -Force
  }
}

if (@($results | Where-Object { -not $_.passed }).Count -gt 0) {
  exit 1
}
