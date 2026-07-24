param(
  [Parameter(Mandatory=$true)]
  [string]$ProjectPath,

  [Parameter(Mandatory=$true)]
  [string]$BackupPath
)

$ErrorActionPreference = "Stop"
$project = (Resolve-Path -LiteralPath $ProjectPath).Path
$backup = (Resolve-Path -LiteralPath $BackupPath).Path
$backupRoot = Join-Path $project ".agents\skill-backups"
if (-not ($backup + [IO.Path]::DirectorySeparatorChar).StartsWith($backupRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
  throw "BackupPath must be a direct Rubik backup under '$backupRoot'."
}
if (-not (Test-Path -LiteralPath (Join-Path $backup "SKILL.md") -PathType Leaf)) {
  throw "The selected backup is incomplete: SKILL.md is missing."
}
$destination = Join-Path $project ".agents\skills\rubik-thinking"
$receiptSource = Join-Path $backup ".install-receipt.json"
$receiptPath = Join-Path $project ".agents\skill-install-state\rubik-thinking.json"
if (Test-Path -LiteralPath $destination) {
  throw "Refusing to overwrite the active skill. Remove it safely before restoring a backup."
}
New-Item -ItemType Directory -Path (Split-Path $destination) -Force | Out-Null
$stage = Join-Path (Split-Path $destination) (".rubik-restore-" + [guid]::NewGuid().ToString("N"))
try {
  Copy-Item -LiteralPath $backup -Destination $stage -Recurse
  if (Test-Path -LiteralPath (Join-Path $stage ".install-receipt.json")) {
    Remove-Item -LiteralPath (Join-Path $stage ".install-receipt.json") -Force
  }
  Move-Item -LiteralPath $stage -Destination $destination
  if (Test-Path -LiteralPath $receiptSource -PathType Leaf) {
    New-Item -ItemType Directory -Path (Split-Path $receiptPath) -Force | Out-Null
    Copy-Item -LiteralPath $receiptSource -Destination $receiptPath -Force
  }
} catch {
  if (Test-Path -LiteralPath $stage) {
    Remove-Item -LiteralPath $stage -Recurse -Force
  }
  throw
}
Write-Host "Restored Rubik skill from '$backup' to '$destination'."
