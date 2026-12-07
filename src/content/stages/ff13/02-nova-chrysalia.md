---
edition: ff13
order: 2
title: Patch the game with Nova Chrysalia
short: Nova Chrysalia patch
kind: packed
authors: the XIII Trilogy Research Team
tested: "2.0.9"
sources:
  - label: Official setup guide
    url: https://github.com/LR-Research-Team/Datalog/wiki/%5BGUIDE%5D-Setting-up-the-Nova-Chrysalia-Mod-manager
interactive: true
needsLogin: Discord
check: "`BIN\\ffxiiiimg.exe` has today's date, and the game still starts."
backup:
  - "BIN\\ffxiiiimg.exe"
  - "GAME\\white_data\\sys"
changes:
  - "BIN\\ffxiiiimg.exe"
  - "GAME\\white_data\\sys (file lists)"
---

Nova Chrysalia is the mod manager for the whole XIII trilogy. Here it does one job: it patches the game executable, including the 4 GB memory patch that NovaFix recommends. It is not needed to launch the game afterwards.

#### Ask the person

- They download Nova Chrysalia themselves. It's distributed through the team's Discord, linked from the setup guide, which needs their login.

#### Procedure

1. Back up the executable and the `sys` folder. Check the size first:

```powershell
"{0:N1} GB" -f ((Get-ChildItem "$GAME\white_data\sys" -Recurse | Measure-Object Length -Sum).Sum / 1GB)
Copy-Item "$BIN\ffxiiiimg.exe" "$BK\ffxiiiimg.exe.original"
Copy-Item "$GAME\white_data\sys" "$BK\sys_before_patch" -Recurse
```

2. The person extracts Nova Chrysalia to its own folder, **outside** the game folder, and runs `NovaChrysalia.exe`.
3. The person points it at the game folder and applies the game patch, as the setup guide describes. The filesystem stays in **packed** mode: every mod in this guide installs into the packed archives.

#### Verify

```powershell
(Get-Item "$BIN\ffxiiiimg.exe").LastWriteTime        # today
Test-Path "$GAME\white_data\db"                      # False: still packed. True means it was unpacked.
```

Then the person starts the game once and reaches the title screen.

#### If it fails

- `white_data\db` exists: the game was unpacked. Stop, and ask the person to switch back to packed mode in Nova Chrysalia before any later stage.
- The game no longer starts: restore `ffxiiiimg.exe.original` and `sys_before_patch`, then report.

#### Roll back

Restore the two backups, or have the person run Steam's file verification, which also undoes every later packed mod.
