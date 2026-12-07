# Definitive Editions: Final Fantasy XIII. Preflight and backup.
# Needs helpers.ps1 loaded first. Changes nothing in the game folder.

Assert-GameClosed

"Game executable present : " + (Test-Path "$BIN\ffxiiiimg.exe")                      # must be True
"d3d9.dll is            : " + (Get-Item "$BIN\d3d9.dll" -ErrorAction SilentlyContinue).VersionInfo.ProductName   # "NovaFix" once stage 3 is done
"Old ReShade\d3d9.dll   : " + (Test-Path "$BIN\ReShade\d3d9.dll")                    # must be False before stage 10
"GPU                    : " + ((Get-CimInstance Win32_VideoController).Name -join ', ')   # an NVIDIA RTX card for stage 10
"Free space on C: (GB)  : " + [int]((Get-PSDrive C).Free / 1GB)
"7-Zip present          : " + (Test-Path $Z)

# Back up every mod and config file before changing anything.
$BK = "$env:USERPROFILE\Desktop\FF13_mod_backup_$(Get-Date -Format yyyyMMdd_HHmm)"
New-Item -ItemType Directory -Force "$BK\ReShade" | Out-Null
Get-ChildItem "$BIN\*" -File -Include *.dll, *.ini | Copy-Item -Destination $BK
Get-ChildItem "$BIN\ReShade\*" -File -Include *.dll, *.ini -ErrorAction SilentlyContinue | Copy-Item -Destination "$BK\ReShade"
"Backup written to      : $BK"
