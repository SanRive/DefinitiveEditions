---
edition: ff13
order: 5
title: Console button prompts
short: Button prompts
kind: packed
authors: Krisan Thyme, with Echelo and Scarlet Crusade
tested: "2.0"
sources:
  - label: Nexus Mods, mod 60
    url: https://www.nexusmods.com/finalfantasy13/mods/60
interactive: true
needsLogin: Nexus Mods
check: Battle menus show your controller's own icons.
backup:
  - "GAME\\white_data\\sys"
changes:
  - "GAME\\white_data\\Install Console Button Prompts.bat"
  - "GAME\\white_data\\mod\\"
  - "GAME\\white_data\\sys\\white_img*"
---

Replaces the generic PC button icons with PlayStation or Xbox ones.

#### Ask the person

- PlayStation or Xbox icons. Tested: PlayStation, option 1.

#### Procedure

1. Back up `GAME\white_data\sys` to `$BK\sys_before_buttons`.
2. Copy the download's contents into `GAME\white_data`. That adds `Install Console Button Prompts.bat` and a `mod` folder.
3. The person runs `Install Console Button Prompts.bat` and picks a style.
4. In game, the person sets **Settings, On-Screen Button Explanations** to **Controller Type**.

#### Verify

```powershell
Get-Item "$GAME\white_data\sys\white_img*" | Select-Object Name, LastWriteTime        # today
```

The person confirms the icons in a battle menu.

#### Roll back

Restore `$BK\sys_before_buttons`.
