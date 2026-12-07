---
edition: ff13
order: 4
title: HD models and HD textures
short: HD models and textures
kind: packed
authors: MJB (HD Models Plus) and Team NGS (The FF XIII HD Project)
tested: "4.1.7 and 4.0.0"
sources:
  - label: HD Models Plus, Nexus 11
    url: https://www.nexusmods.com/finalfantasy13/mods/11
  - label: The FF XIII HD Project, Nexus 17
    url: https://www.nexusmods.com/finalfantasy13/mods/17
interactive: true
needsLogin: Nexus Mods
check: "The files `white_scru.win32.bin` and `white_scrc.win32.bin` in `GAME\\white_data\\sys` have today's date, and characters look sharper in game."
backup:
  - "GAME\\white_data\\sys"
changes:
  - "GAME\\white_data\\sys\\white_scru.win32.bin"
  - "GAME\\white_data\\sys\\white_scrc.win32.bin"
  - "GAME\\white_data\\sys (file lists)"
---

HD Models Plus gives the main cast their high-detail models everywhere, not only in cutscenes. The HD Project replaces textures for characters, Eidolons, enemies, environments, NPCs and weapons. Both rewrite the same packed archives and share working files, so they live in one folder.

#### Ask the person

- They download both from Nexus Mods.
- Which characters get HD models, and whether Lightning gets the higher-resolution hair. Tested: the whole main cast, and yes to the hair. It looks sharper; her hair animates less in cutscenes.

#### Procedure

1. Check free space. The HD Project's first run needs up to 20 GB of temporary space, on top of the backup.
2. Back up `GAME\white_data\sys` to `$BK\sys_before_hd`.
3. Extract both downloads into the **same** folder, outside the game folder.
4. The person runs `_FF XIII HD Models+ Install.bat` and makes their choices. Both batch files prompt with `CHOICE`, so they can't be scripted.
5. The person runs `_FFXIII HD Project.bat` and chooses **A, Install All HD Textures**. It takes a while.

#### Verify

```powershell
Get-Item "$GAME\white_data\sys\white_scru.win32.bin", "$GAME\white_data\sys\white_scrc.win32.bin" |
  Select-Object Name, LastWriteTime                                    # both today
```

The person confirms in game that characters look sharper.

#### If it fails

- Out of space during the HD Project: free space, restore `sys_before_hd`, and run both installers again.

#### Roll back

Restore `$BK\sys_before_hd` over `GAME\white_data\sys`. That also removes anything installed after it.
