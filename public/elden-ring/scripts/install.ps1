# Definitive Editions: Elden Ring. Stages 4 and 5 as commands.
# Needs helpers.ps1 loaded first. Run it block by block and stop at the first error.
# $SRC must hold the three downloads plus the person's own nvngx_dlssnr.dll.
#
# This script never touches Windows security settings. If Defender removes ERSS-FG.dll it stops
# and says so. What happens next is the person's decision (guide stage 3).

Assert-GameClosed
Backup-GameFolder

foreach ($n in 'winmm.dll', 'OptiScaler.ini', 'OptiScaler', 'D3D12.dll', 'ERSS-FG.dll', 'ERSS2') {
  if (Test-Path "$GAME\$n") { throw "$n already exists in the game folder. Stop and ask the person before replacing it." }
}

# --- Verify downloads. Hashes are for the tested versions. A newer release will differ: say so and ask. ---
Assert-Hash "$SRC\ERSS-FG-v4.14.1-Release.7z" "58363C44DBDEDCD1F67FF84F590D84C557BD596266E89E15C62FFD292140B266"
Assert-Hash "$SRC\ERSS-Addon-RemoveFrameTimeConstraint-v0.1.0-Release.7z" "7B6C75A7D29B6DB0CEE500FFD36AE8AB70DCA8FAD55D4B1B7D245671CDE2FD69"
Assert-Hash "$SRC\OptiScaler-NR-v0.8.10.zip" "78A8E357B45E849205CB817F79FCCC4CCC61DD3251C48E1A428E616159226FEC"

$nr = (Get-FileHash "$SRC\nvngx_dlssnr.dll").Hash                # supplied by the person, never downloaded by an agent
$known = @{
  "CDFA6C1EC784867182164C7836F324F087B5C9F374D0C9FE46F54999FEABF3ED" = "310.9"   # RTX 20/30/40
  "E67DEE209320CDAFE0E93E45675D7AA34323A53ACC57A72B2E40A181581C989A" = "310.8"   # RTX 20/30/40
  "2BC19BC09A7B89DD44F73E2AC0108FCC586E2154BDD0830F242F4F040E28789F" = "310.9"   # RTX 50
  "E16BCF15E16E13F527491CDF7845B2FE6521A738D8F7C9C721866A8496E1FC8E" = "310.8"   # RTX 50
}
if (-not $known.ContainsKey($nr)) { throw "Unknown nvngx_dlssnr.dll ($nr). Do not install it." }

# --- Stage 4. ERSS-FG. The archives are encrypted: the password is the author's name. ---
& $Z x "$SRC\ERSS-FG-v4.14.1-Release.7z" "-o$SRC\erss" -phuutaiii -y | Out-Null
& $Z x "$SRC\ERSS-Addon-RemoveFrameTimeConstraint-v0.1.0-Release.7z" "-o$SRC\erss-addon" -phuutaiii -y | Out-Null

# A wrongly decrypted file is the right size but blank. A real DLL starts with "MZ".
$fs = [IO.File]::OpenRead("$SRC\erss\D3D12.dll"); $b = New-Object byte[] 2; [void]$fs.Read($b, 0, 2); $fs.Close()
if ([Text.Encoding]::ASCII.GetString($b) -ne 'MZ') { throw "ERSS files did not decrypt. Check 7-Zip and the password." }

if (-not (Test-Path "$SRC\erss\ERSS-FG.dll")) {
  throw "ERSS-FG.dll is missing right after extraction. Defender probably removed it. Stop: this is the person's decision (guide stage 3)."
}
Copy-Item "$SRC\erss\D3D12.dll", "$SRC\erss\ERSS-FG.dll", "$SRC\erss\ERSSReShadeStub.addon" $GAME
Copy-Item "$SRC\erss\ERSS2" "$GAME\ERSS2" -Recurse
New-Item -ItemType Directory -Force "$GAME\ERSS2\addons" | Out-Null
Copy-Item "$SRC\erss-addon\ERSS2\addons\RemoveFrameTimeConstraint.dll" "$GAME\ERSS2\addons\"

# --- Stage 5. The OptiScaler DLSS-NR fork, as winmm.dll ---
Expand-Archive "$SRC\OptiScaler-NR-v0.8.10.zip" "$SRC\optiscaler" -Force
Copy-Item "$SRC\optiscaler\OptiScaler.dll" "$GAME\winmm.dll"
Copy-Item "$SRC\optiscaler\OptiScaler" "$GAME\OptiScaler" -Recurse
Copy-Item "$SRC\optiscaler\OptiScaler.ini" $GAME
Copy-Item "$GAME\ERSS2\bin\nvngx_dlss.dll" "$GAME\nvngx_dlss.dll"
Copy-Item "$SRC\nvngx_dlssnr.dll" $GAME

Set-IniValue "$GAME\OptiScaler.ini" Upscalers Dx12Upscaler dlss
Set-IniValue "$GAME\OptiScaler.ini" DlssNr Enabled true
Set-IniValue "$GAME\OptiScaler.ini" DlssNr RunBeforeSR true
Set-IniValue "$GAME\OptiScaler.ini" DlssNr FinishedPicture false
Set-IniValue "$GAME\OptiScaler.ini" DlssNr Passes 1
Set-IniValue "$GAME\OptiScaler.ini" DlssNr ToggleKey 0x75
if ($known[$nr] -eq "310.9") { Set-IniValue "$GAME\OptiScaler.ini" DlssNr Preset 2 }
Set-IniValue "$GAME\OptiScaler.ini" Menu ShortcutKey 0x21
Set-IniValue "$GAME\OptiScaler.ini" Log LogToFile true
Set-IniValue "$GAME\OptiScaler.ini" Log LogLevel 2

Start-Sleep 5
if (-not (Test-Path "$GAME\ERSS-FG.dll")) {
  throw "ERSS-FG.dll was removed from the game folder. Report the Defender detection to the person. Do not work around it."
}
"Files are in place. The person now launches with ersc_launcher.exe and does stage 6 in game. Then run verify.ps1."
