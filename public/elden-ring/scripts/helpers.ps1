# Definitive Editions: Elden Ring. Variables and helpers.
# Windows PowerShell 5.1. Read this file before running it, and confirm every path with the person.
# Load it first:   . .\helpers.ps1

$GAME = "C:\Program Files (x86)\Steam\steamapps\common\ELDEN RING\Game"
$SRC  = "$env:USERPROFILE\Downloads\EldenRing_DLSS5"   # the downloads, exactly as downloaded
$Z    = "C:\Program Files\7-Zip\7z.exe"

function Assert-GameClosed {
  if (Get-Process eldenring -ErrorAction SilentlyContinue) {
    throw "Close Elden Ring first. Ask the person to quit from the game; do not kill it."
  }
}

function Assert-Hash($File, $Expected) {
  $h = (Get-FileHash $File -Algorithm SHA256).Hash
  if ($h -ne $Expected) { throw "Hash mismatch for $File`n expected $Expected`n got      $h" }
}

# Sets Key in [Section] only, and keeps the file's own "Key   = value" spacing.
function Set-IniValue($Path, $Section, $Key, $Value) {
  $in = $false; $hit = $false
  $out = foreach ($line in [IO.File]::ReadAllLines($Path)) {
    if ($line -match '^\[(.+)\]\s*$') { $in = ($matches[1] -eq $Section) }
    if ($in -and $line -match "^$([regex]::Escape($Key))\s*=") { $hit = $true; $line -replace '=.*$', "=$Value" } else { $line }
  }
  if (-not $hit) { throw "[$Section] $Key not found in $Path" }
  [IO.File]::WriteAllLines($Path, $out)
}

# Logs stay open while the game runs, so read them with sharing enabled.
function Read-Shared($Path) {
  $fs = [IO.File]::Open($Path, 'Open', 'Read', 'ReadWrite'); $sr = New-Object IO.StreamReader($fs)
  try { $sr.ReadToEnd() } finally { $sr.Close() }
}

# Back up every mod and config file. Never print ersc_settings.ini: it holds the co-op password.
function Backup-GameFolder {
  $bk = "$env:USERPROFILE\Desktop\EldenRing_mod_backup_$(Get-Date -Format yyyyMMdd_HHmm)"
  New-Item -ItemType Directory -Force $bk | Out-Null
  Get-ChildItem "$GAME\*" -File -Include *.dll, *.ini, *.addon, *.addon64 | Where-Object Length -lt 100MB | Copy-Item -Destination $bk
  if (Test-Path "$GAME\SeamlessCoop\ersc_settings.ini") { Copy-Item "$GAME\SeamlessCoop\ersc_settings.ini" $bk }
  "Backup written to $bk"
}
