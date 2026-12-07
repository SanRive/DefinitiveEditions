# Definitive Editions: Final Fantasy XIII. Stage 10, the DLSS 5 chain.
# Needs helpers.ps1 loaded first, and preflight.ps1 run. Run it block by block and stop at the first error.
# $SRC must hold the four downloads plus the person's own nvngx_dlssnr.dll.

Assert-GameClosed

# --- Verify downloads. Hashes are for the tested versions. A newer release will differ: say so and ask. ---
Assert-Hash "$SRC\DLSS5-Feeder-2.0.0.zip"    "FA41FE2C5D3DA803688775B802DC373A922DAAB0E721C8154A17066FCDD62584"
Assert-Hash "$SRC\dgVoodoo2_87_6.zip"        "9AFA493396FEEC7108F42A2D97661EEF96BBAAC5ADDF0DFB5CFBC3001CD76A0A"
Assert-Hash "$SRC\OptiScaler-NR-v0.8.93.zip" "8003065D88813B342049B869E8C894F8771C58F3D1A630DDF42FABD5C9D2F5FC"

$nr = (Get-FileHash "$SRC\nvngx_dlssnr.dll").Hash                # supplied by the person, never downloaded by an agent
if ($nr -notin "CDFA6C1EC784867182164C7836F324F087B5C9F374D0C9FE46F54999FEABF3ED",   # 310.9.16, RTX 20/30/40
               "E67DEE209320CDAFE0E93E45675D7AA34323A53ACC57A72B2E40A181581C989A",   # 310.8,    RTX 20/30/40
               "2BC19BC09A7B89DD44F73E2AC0108FCC586E2154BDD0830F242F4F040E28789F",   # 310.9,    RTX 50
               "E16BCF15E16E13F527491CDF7845B2FE6521A738D8F7C9C721866A8496E1FC8E") { # 310.8,    RTX 50
  throw "Unknown nvngx_dlssnr.dll ($nr). Do not install it."
}

Expand-Archive "$SRC\DLSS5-Feeder-2.0.0.zip"    "$SRC\feeder"     -Force
Expand-Archive "$SRC\dgVoodoo2_87_6.zip"        "$SRC\dgvoodoo"   -Force
Expand-Archive "$SRC\OptiScaler-NR-v0.8.93.zip" "$SRC\optiscaler" -Force
& $Z e "$SRC\ReShade_Setup_6.8.0_Addon.exe" "-o$SRC\reshade" ReShade32.dll ReShade64.dll -y | Out-Null

# --- 10a. dgVoodoo2 behind NovaFix ---
Copy-Item "$SRC\dgvoodoo\MS\x86\D3D9.dll" "$BIN\d3d9_chain.dll"
Copy-Item "$SRC\dgvoodoo\dgVoodoo.conf", "$SRC\dgvoodoo\dgVoodooCpl.exe" $BIN
Set-IniValue "$BIN\dgVoodoo.conf" General OutputAPI " d3d11_fl11_0"
Set-IniValue "$BIN\dgVoodoo.conf" DirectX DisableAndPassThru " false"
Set-IniValue "$BIN\dgVoodoo.conf" DirectX VideoCard " internal3D"
Set-IniValue "$BIN\dgVoodoo.conf" DirectX VRAM " 1024"
Set-IniValue "$BIN\dgVoodoo.conf" DirectX dgVoodooWatermark " true"      # set " false" after the first good run

# --- 10b. ReShade (add-on build) as dxgi.dll ---
Copy-Item "$SRC\reshade\ReShade32.dll" "$BIN\dxgi.dll"
if (Test-Path "$BIN\ReShade\d3d9.dll") { Rename-Item "$BIN\ReShade\d3d9.dll" "d3d9.dll.disabled-by-dlss5" }

if (Test-Path "$BIN\ReShade\ReShade.ini") {
  # Existing install: carry the ini over, point its paths into .\ReShade\, add the motion-vector define.
  $pathKeys = 'EffectSearchPaths','TextureSearchPaths','PresetPath','CurrentPresetPath','PresetFiles','PresetSearchPaths','PresetShortcutPaths'
  $out = foreach ($l in [IO.File]::ReadAllLines("$BIN\ReShade\ReShade.ini")) {
    $k = ($l -split '=', 2)[0]
    if ($pathKeys -contains $k -and $l -notmatch '\.\\ReShade\\') { $l = $l.Replace('.\', '.\ReShade\') }
    if ($k -eq 'PreprocessorDefinitions' -and $l -notmatch 'DLSS5_MV_PROVIDER') {
      # Same line. Never a new line: a define on its own line is silently ignored.
      $l = $l + $(if ($l.EndsWith('=')) { '' } else { ',' }) + 'DLSS5_MV_PROVIDER=5'
    }
    $l
  }
  [IO.File]::WriteAllLines("$BIN\ReShade.ini", $out)
  $preset = Join-Path $BIN ((($out | Where-Object { $_ -like 'PresetPath=*' }) -split '=', 2)[1])
} else {
  # New install: the minimal ReShade.ini and preset from the guide (not tested as written).
  New-Item -ItemType Directory -Force "$BIN\ReShade\reshade-shaders\Shaders" | Out-Null
  @(
    '[GENERAL]'
    'EffectSearchPaths=.\ReShade\reshade-shaders\Shaders\**'
    'TextureSearchPaths=.\ReShade\reshade-shaders\Textures\**'
    'PresetPath=.\ReShade\DLSS5.ini'
    'PreprocessorDefinitions=RESHADE_DEPTH_LINEARIZATION_FAR_PLANE=1000.0,RESHADE_DEPTH_INPUT_IS_UPSIDE_DOWN=0,RESHADE_DEPTH_INPUT_IS_LOGARITHMIC=0,RESHADE_DEPTH_INPUT_IS_REVERSED=0,DLSS5_MV_PROVIDER=5'
    ''
    '[INPUT]'
    'KeyOverlay=36,0,0,0'
  ) | Set-Content "$BIN\ReShade.ini" -Encoding ascii
  $preset = "$BIN\ReShade\DLSS5.ini"
  @('PreprocessorDefinitions=', 'Techniques=', 'TechniqueSorting=') | Set-Content $preset -Encoding ascii
  "NOTE: ReShade.fxh and ReShadeUI.fxh must be in $BIN\ReShade\reshade-shaders\Shaders (from https://github.com/crosire/reshade-shaders)."
}

# --- 10c. Feeder add-on and shader, and DLSS5_Feed first in the active preset ---
Copy-Item "$SRC\feeder\dlss5-feed.addon32" $BIN
Copy-Item "$SRC\feeder\reshade-shaders\Shaders\DLSS5_Feed.fx" "$BIN\ReShade\reshade-shaders\Shaders\"
$out = foreach ($l in [IO.File]::ReadAllLines($preset)) {
  if ($l -match '^(Techniques|TechniqueSorting)=' -and $l -notmatch 'DLSS5_Feed@') {
    $l = ($l -replace '^(\w+)=', '$1=DLSS5_Feed@DLSS5_Feed.fx,').TrimEnd(',')
  } elseif ($l -match '^PreprocessorDefinitions=' -and $l -notmatch 'DLSS5_MV_PROVIDER') {
    $l = $l + $(if ($l.EndsWith('=')) { '' } else { ',' }) + 'DLSS5_MV_PROVIDER=5'
  }
  $l
}
[IO.File]::WriteAllLines($preset, $out)

# --- 10d. The 64-bit helper ---
$H = "$BIN\host64"; New-Item -ItemType Directory -Force $H | Out-Null
Copy-Item "$SRC\feeder\host64\dlss5-feed-host64.exe" $H
Copy-Item "$SRC\reshade\ReShade64.dll" "$H\dxgi.dll"
Copy-Item "$SRC\optiscaler\OptiScaler.dll" "$H\winmm.dll"
Copy-Item "$SRC\optiscaler\OptiScaler" "$H\OptiScaler" -Recurse
Copy-Item "$SRC\optiscaler\OptiScaler.ini" $H
Copy-Item "$SRC\nvngx_dlssnr.dll" $H
if (Test-Path "$SRC\nvngx_dlss.dll") { Copy-Item "$SRC\nvngx_dlss.dll" $H }

Set-IniValue "$H\OptiScaler.ini" Upscalers Dx12Upscaler dlss
Set-IniValue "$H\OptiScaler.ini" DlssNr Enabled true
Set-IniValue "$H\OptiScaler.ini" DlssNr Preset 2
Set-IniValue "$H\OptiScaler.ini" DlssNr Style 2
Set-IniValue "$H\OptiScaler.ini" DlssNr WorkingScale 0.75
Set-IniValue "$H\OptiScaler.ini" Log LogToFile true
Set-IniValue "$H\OptiScaler.ini" Log LogLevel 2

"Stage 10 files are in place. Launch the game, then run verify.ps1."
