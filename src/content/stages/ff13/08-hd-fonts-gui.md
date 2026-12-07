---
edition: ff13
order: 8
title: HD fonts, GUI, maps and save art
short: HD fonts, GUI and maps
kind: runtime
authors: dendonflo
tested: "4.1, with Smooth Maps 2.3 and Artwork Savefiles 1.1"
sources:
  - label: 4K HD Fonts and GUI, Nexus 67
    url: https://www.nexusmods.com/finalfantasy13/mods/67
needsLogin: Nexus Mods
check: "`BIN\\HDTextures.log` says `HDTextures mod loaded` and reports how many entries it indexed (1,408 in the tested setup)."
backup:
  - "BIN\\version.dll, if one exists"
changes:
  - "BIN\\version.dll"
  - "BIN\\hd_textures\\"
  - "BIN\\HDTextures.log"
---

Sharp menus and fonts at high resolution, smooth minimaps, and artwork on the save screens. This one doesn't touch game files: a small loader, `version.dll`, swaps textures as the game requests them. Smooth Maps and Artwork Savefiles are optional files on the same Nexus page, and the same loader handles them.

#### Ask the person

- They download the **standalone** version of the base mod, plus Smooth Maps and Artwork Savefiles if they want them.

#### Procedure

1. If `BIN\version.dll` already exists, it belongs to something else. Ask before replacing it.
2. Copy `version.dll` and the `hd_textures` folder into `BIN`. The tested folder is about 3.1 GB, 2,197 files.
3. Copy the Smooth Maps folders (`map_scene…`) and the Artwork Savefiles folder (`savefiles000`) into `BIN\hd_textures`.

#### Verify

After the person launches the game once:

```powershell
Read-Shared "$BIN\HDTextures.log"        # "HDTextures mod loaded", and the number of entries it indexed
(Get-FileHash "$BIN\version.dll").Hash.Substring(0,16)        # 79805D6C5BAA1F0A for 4.1
```

#### Roll back

Delete `BIN\version.dll` and `BIN\hd_textures`.
