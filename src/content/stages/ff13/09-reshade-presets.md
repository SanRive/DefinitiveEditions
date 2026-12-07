---
edition: ff13
order: 9
title: ReShade presets
short: ReShade presets
kind: runtime
authors: crosire (ReShade), Chaossms, ChaserJZX, Phoenix and Awesome Mods (presets)
sources:
  - label: ReShade
    url: https://reshade.me/
  - label: JustMyFXIII, Nexus 43
    url: https://www.nexusmods.com/finalfantasy13/mods/43
  - label: Clean ReShade Preset, Nexus 15
    url: https://www.nexusmods.com/finalfantasy13/mods/15
  - label: FFXIII Visual Enhancer, Nexus 22
    url: https://www.nexusmods.com/finalfantasy13/mods/22
  - label: Enhanced Final Fantasy XIII, Nexus 44
    url: https://www.nexusmods.com/finalfantasy13/mods/44
needsLogin: Nexus Mods
check: "`BIN\\ReShade` holds your preset files and a `reshade-shaders` folder, and no `d3d9.dll`."
backup:
  - "BIN\\ReShade\\ (the whole folder, if it exists)"
changes:
  - "BIN\\ReShade\\"
---

Optional colour grading. Pick any preset, or none. The tested setup keeps four and uses JustMyFXIII. ReShade itself goes in during stage 10, in the one place that works with DLSS 5, so this stage only collects files.

#### Ask the person

- Which preset, if any. Skip the stage if none; stage 10 then creates a minimal preset.

#### Procedure

1. Create `BIN\ReShade`.
2. Put the preset `.ini` files in it.
3. Put the shaders in `BIN\ReShade\reshade-shaders` (`Shaders` and `Textures` subfolders). The Clean ReShade Preset package includes a shader folder. Other presets list the shader packs they need on their pages; ReShade's installer or the [reshade-shaders](https://github.com/crosire/reshade-shaders) repository provides them.
4. Do **not** put a `d3d9.dll` in `BIN\ReShade`. NovaFix loads `ReShade\d3d9.dll` as a DirectX 9 ReShade, and that blocks the chain in stage 10. Several of these presets were made for ReShade 4.7 or SweetFX, and some packages ship their own old `d3d9.dll`. Leave those out. The presets load in ReShade 6.8 once their shaders are present.
5. If the person had ReShade through NovaFix before, `BIN\ReShade\d3d9.dll` and `BIN\ReShade\ReShade.ini` already exist. Leave them for stage 10: it renames the DLL to `d3d9.dll.disabled-by-dlss5` and carries the ini over.

#### Verify

```powershell
Get-ChildItem "$BIN\ReShade\*.ini" | Select-Object Name                 # the presets
Test-Path "$BIN\ReShade\reshade-shaders\Shaders"                         # True
Test-Path "$BIN\ReShade\d3d9.dll"                                        # False, unless stage 10 will rename it
```

#### Roll back

Delete `BIN\ReShade`, or restore it from the backup.
