# Definitive Editions: Final Fantasy XIII. Verification after launch.
# Needs helpers.ps1 loaded first. Read-only.
# Launch the game (Start-Process "steam://rungameid/292120", or ask the person), wait until they are
# past the title screen (shader compile about 20 s, helper start about 7 s), then run this.

$checks = @(
  @{ File = "$BIN\NovaFix.log";                Must = 'D3D9 renderer: chain' },
  @{ File = "$BIN\ReShade.log";                Must = 'Registered add-on "DLSS 5 Feed' },
  @{ File = "$BIN\dlss5-feed.log";             Must = 'technique found' },
  @{ File = "$BIN\dlss5-feed.log";             Must = 'host connected' },
  @{ File = "$BIN\host64\dlss5-feed-host.log"; Must = 'neural model (feature 18) loaded' },
  @{ File = "$BIN\host64\OptiScaler.log";      Must = 'DLSS-NR: feature created' }
)
foreach ($c in $checks) {
  $ok = (Test-Path $c.File) -and ((Read-Shared $c.File) -match [regex]::Escape($c.Must))
  "{0}  {1}  ({2})" -f $(if ($ok) { 'PASS' } else { 'FAIL' }), $c.Must, (Split-Path $c.File -Leaf)
}

# Known failure strings
if ((Test-Path "$BIN\ReShade.log") -and ((Read-Shared "$BIN\ReShade.log") -match 'only limited add-on')) {
  "FAIL  dxgi.dll is the standard ReShade build. Use ReShade32.dll from the add-on installer."
}

# Cost and frame rate, from the logs
(Read-Shared "$BIN\host64\OptiScaler.log") -split "`n" | Select-String 'DLSS-NR GPU window' | Select-Object -Last 2
(Read-Shared "$BIN\dlss5-feed.log")        -split "`n" | Select-String '600 frames'         | Select-Object -Last 1

# Live tuning: change [DlssNr] keys in host64\OptiScaler.ini with Set-IniValue while the game runs,
# wait 25 seconds, then read the next two 'DLSS-NR GPU window' lines.
