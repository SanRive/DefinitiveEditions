# Definitive Editions: Final Fantasy XIII. Variables and helpers.
# Windows PowerShell 5.1. Read this file before running it, and confirm every path with the person.
# Load it first:   . .\helpers.ps1

$GAME = "C:\Program Files (x86)\Steam\steamapps\common\FINAL FANTASY XIII"
$BIN  = "$GAME\white_data\prog\win\bin"
$SRC  = "$env:USERPROFILE\Downloads\FF13_DLSS5"     # the downloads, exactly as downloaded
$Z    = "C:\Program Files\7-Zip\7z.exe"

function Assert-GameClosed {
  if (Get-Process ffxiiiimg, dlss5-feed-host64 -ErrorAction SilentlyContinue) {
    throw "Close Final Fantasy XIII first. Ask the person to quit from the game; do not kill it."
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
