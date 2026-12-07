---
edition: ff13
order: 3
title: NovaFix
short: NovaFix
kind: runtime
authors: KartinX
tested: "1.0.2"
sources:
  - label: Nexus Mods, mod 75
    url: https://www.nexusmods.com/finalfantasy13/mods/75
needsLogin: Nexus Mods
check: "`BIN\\NovaFix.log` exists and starts with `Loaded version`."
backup:
  - "BIN\\d3d9.dll, if one exists"
changes:
  - "BIN\\d3d9.dll"
  - "BIN\\NovaFix.ini"
  - "BIN\\NovaFix.log"
---

The engine fix everything else builds on: borderless fullscreen, any render resolution, better shadows and anti-aliasing, a frame rate cap, controller hot-plugging and its own settings overlay. Stage 10 depends on two of its behaviours: the borderless display, and its "chain" slot, which loads `d3d9_chain.dll` after itself.

#### Ask the person

- They download it from Nexus Mods (their login) and tell you where the archive is.
- Their screen resolution, and the MSAA level they want. NovaFix's lowest MSAA is 2x; it can't be switched off.

#### Procedure

1. Check for conflicts. A `d3d9.dll` already in `BIN` that isn't NovaFix is another wrapper, for example FF13Fix. NovaFix's notes say not to combine them. Ask before replacing it.

```powershell
(Get-Item "$BIN\d3d9.dll" -ErrorAction SilentlyContinue).VersionInfo.ProductName
```

2. Copy `d3d9.dll` from the download into `BIN`. If the download includes a `NovaFix.ini`, copy it too.
3. The person starts the game once, so NovaFix writes its log and settings, and quits.
4. With the game closed, set the values below in `BIN\NovaFix.ini`. Section names aren't listed here, so find each key first, then edit it in place with `Set-IniValue`:

```powershell
Select-String "$BIN\NovaFix.ini" -Pattern '^\[|^(DisplayMode|CustomBackBuffer|ShadowResolution|MSAA|AnisotropicFiltering|FrameRateLimit|VSyncMode|D3D9Backend)\b'
```

The person can set them in game instead: <kbd>F10</kbd> opens NovaFix; on a controller, both sticks pressed in, or Start and Back together.

| Setting | Tested value | Notes |
|---|---|---|
| `DisplayMode` | `BorderlessFullscreen` | Required by stage 10 |
| `OverrideLauncherGraphics` | `On` | |
| `CustomBackBuffer`, width, height | `On`, the screen's resolution | Tested at 2560, 1440 |
| `ShadowResolution` | `4096` | |
| `MSAA` | `4` | Hides depth from ReShade later. Harmless: the motion estimator works from the picture. |
| `AnisotropicFiltering` | `16` | |
| `HighResolutionScissorFix`, `OptimizeUiVertexBuffer`, `CorrectScreenSpaceAlignment` | `On` | |
| `FrameRateLimit`, `VSyncMode`, `TripleBuffering` | `120`, `Off`, `Automatic` | |
| `SmartControllerHotplug`, `SchedulingStability`, `HighFpsCorrectness` | `On` | |
| `D3D9Backend` | `Automatic` | Never change it. With `d3d9_chain.dll` present, this is what chains to dgVoodoo2. |

#### Verify

```powershell
Get-Content "$BIN\NovaFix.log" -TotalCount 1                           # starts with "Loaded version"
(Get-FileHash "$BIN\d3d9.dll").Hash.Substring(0,16)                    # 1E2C96F2101F81BF for 1.0.2
```

#### Roll back

Delete `BIN\d3d9.dll` and `BIN\NovaFix.ini`, or restore them from the backup.
