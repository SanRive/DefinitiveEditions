# Definitive Editions: Elden Ring. Verification after launch.
# Needs helpers.ps1 loaded first. Read-only.
# The person launches with ersc_launcher.exe, loads into the world and finishes stage 6. Then run this.

"ERSS-FG.dll still present : " + (Test-Path "$GAME\ERSS-FG.dll")

$loader = if (Test-Path "$GAME\ERSS2\ERSS2Loader.log") { Read-Shared "$GAME\ERSS2\ERSS2Loader.log" } else { '' }
$loaded = ($loader -match '"ERSS-FG\.dll" handle: (?!0{16})[0-9A-F]{16}')
"{0}  ERSS-FG.dll loaded  (ERSS2Loader.log)" -f $(if ($loaded) { 'PASS' } else { 'FAIL' })
if ($loader -match 'Failed to load|Unable to find ERSS module file') {
  "      Windows blocked or removed ERSS-FG.dll. This is the person's decision: guide stage 3."
}

$checks = @(
  @{ File = "$GAME\ERSS2\ERSS-FG.log"; Must = 'Creating DLSS feature handle'; Note = 'DLSS selected in the ERSS window' },
  @{ File = "$GAME\ERSS2\ERSS-FG.log"; Must = 'Enabling DLSS-G';              Note = 'frame generation (only after a restart; optional)' },
  @{ File = "$GAME\OptiScaler.log";    Must = 'DLSS-NR: feature created';     Note = 'DLSS 5 model created' }
)
foreach ($c in $checks) {
  $ok = (Test-Path $c.File) -and ((Read-Shared $c.File) -match [regex]::Escape($c.Must))
  "{0}  {1}  ({2})" -f $(if ($ok) { 'PASS' } else { 'FAIL' }), $c.Must, $c.Note
}

# What the person chose in game (ERSS writes it here)
Select-String -Path "$GAME\ERSS2\ERSS-FG.toml" -Pattern '^(ScalingMode = "|IsHDR|DLSSMode|FrameGenMode|ReflexMode)' | ForEach-Object Line

# Cost per frame, and the resolution DLSS 5 works at
(Read-Shared "$GAME\OptiScaler.log") -split "`n" | Select-String 'DLSS-NR: feature created|DLSS-NR GPU window' | Select-Object -Last 3
