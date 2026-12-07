---
edition: ff13
order: 6
title: Centered camera
short: Centered camera
kind: packed
authors: Filiperamos96 (Centered Camera) and MJB (Gameplay Tweaks and Hard Mode)
tested: "1 and 1.1.16"
sources:
  - label: Centered Camera, Nexus 74
    url: https://www.nexusmods.com/finalfantasy13/mods/74
  - label: Gameplay Tweaks and Hard Mode, Nexus 5
    url: https://www.nexusmods.com/finalfantasy13/mods/5
interactive: true
needsLogin: Nexus Mods
check: The character stands in the middle of the screen while exploring.
backup:
  - "GAME\\white_data\\sys"
changes:
  - "GAME\\white_data\\sys\\white_img* (the game database)"
---

Puts the camera directly behind the character. Gameplay Tweaks is used only as the toolkit that applies it (FFXIIIwdbMod and `ff13tool`). Its own gameplay changes (drop rates, Crystarium, run speed and others) are optional `.txt` tweaks, and were not applied in the tested setup.

#### Ask the person

- Whether they want any of Gameplay Tweaks' own changes. If yes, they choose them from its own documentation; this guide doesn't cover them.

#### Procedure

1. Back up `GAME\white_data\sys` to `$BK\sys_before_camera`.
2. Extract Gameplay Tweaks to its own folder.
3. Drop the Centered Camera files into that folder, next to the other `.bat` and `.txt` files.
4. The person runs `- Centered Camera.bat`. The first time, it asks where the game is installed.

#### Verify

```powershell
Get-Item "$GAME\white_data\sys\white_img*" | Select-Object Name, LastWriteTime        # today
```

The person confirms in game that the character is centred while exploring.

#### Roll back

Restore `$BK\sys_before_camera`.
