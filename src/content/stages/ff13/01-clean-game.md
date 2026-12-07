---
edition: ff13
order: 1
title: Start from a clean game
short: Clean game
kind: prepare
authors: Steam
interactive: true
check: The game reaches the title screen.
backup:
  - "Documents\\My Games\\FINAL FANTASY XIII (the saves)"
---

The baseline every later stage assumes: an unmodified Steam install that has been launched once.

#### Ask the person

- Where is the game installed? `GAME` must contain `white_data\prog\win\bin\ffxiiiimg.exe`. Don't assume the default Steam library.
- Is it the Steam version? The Microsoft Store version isn't supported by NovaFix. If it isn't Steam, stop and say so.
- Has this install been modded before? If yes, the person runs **Properties, Installed Files, Verify integrity of game files** now. This is the last time that button may be used: after stage 2 it would undo the patch and every packed mod.

#### Procedure

1. Set `$GAME` in `helpers.ps1` to the confirmed path, load it (`. .\helpers.ps1`), then run `preflight.ps1`. It changes nothing in the game folder. It reports the GPU, free space and 7-Zip, and copies every `.dll` and `.ini` in `BIN` to a dated backup folder on the Desktop, held in `$BK`.
2. The person launches the game once from Steam, reaches the title screen and quits. That creates its settings files.
3. Copy the save folder into the same backup folder:

```powershell
$docs = [Environment]::GetFolderPath('MyDocuments')          # follows OneDrive redirection
Copy-Item "$docs\My Games\FINAL FANTASY XIII" "$BK\saves" -Recurse
```

#### Verify

```powershell
Test-Path "$BIN\ffxiiiimg.exe"                                # True
Test-Path "$docs\My Games\FINAL FANTASY XIII"                  # True after the first launch
Get-ChildItem "$BIN\*.dll" | Select-Object Name                # a clean game has no d3d9.dll, dxgi.dll or version.dll here
```

#### If it fails

- `ffxiiiimg.exe` not found: the path is wrong. Ask again. Don't search the disk and guess.
- A `d3d9.dll`, `dxgi.dll` or `version.dll` is already in `BIN`: earlier mods are present. List them to the person and ask whether to keep them. Don't delete them.
