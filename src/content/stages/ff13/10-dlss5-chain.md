---
edition: ff13
order: 10
title: The DLSS 5 chain
short: DLSS 5 chain
kind: runtime
authors: jlrouzies-fr (DLSS5-Feeder and the OptiScaler DLSS-NR fork), Dege (dgVoodoo2), crosire (ReShade)
tested: "Feeder 2.0.0, dgVoodoo2 2.87.6, fork v0.8.93, ReShade 6.8.0"
sources:
  - label: DLSS5-Feeder
    url: https://github.com/jlrouzies-fr/DLSS5-Feeder
  - label: dgVoodoo2
    url: https://github.com/dege-diosg/dgVoodoo2
  - label: OptiScaler DLSS-NR fork
    url: https://github.com/jlrouzies-fr/OptiScaler-DLSSNR-PreSR-Multipass
  - label: ReShade
    url: https://reshade.me/
check: "Every file in the list below is in place, and `BIN\\ReShade` still has no `d3d9.dll`."
backup:
  - "BIN\\*.dll and BIN\\*.ini"
  - "BIN\\ReShade\\*.dll and BIN\\ReShade\\*.ini"
changes:
  - "BIN\\d3d9_chain.dll"
  - "BIN\\dgVoodoo.conf"
  - "BIN\\dgVoodooCpl.exe"
  - "BIN\\dxgi.dll"
  - "BIN\\ReShade.ini"
  - "BIN\\dlss5-feed.addon32"
  - "BIN\\ReShade\\reshade-shaders\\Shaders\\DLSS5_Feed.fx"
  - "BIN\\ReShade\\<active preset>.ini"
  - "BIN\\ReShade\\d3d9.dll renamed to d3d9.dll.disabled-by-dlss5, if present"
  - "BIN\\host64\\"
---

Five downloads, placed by hand. They are listed with their hashes under [Downloads](#downloads). The Feeder has an automatic installer, `Install-DLSS5Feeder.ps1`, but don't use it here: it installs dgVoodoo2 as `d3d9.dll`, which is NovaFix's file. This guide chains dgVoodoo2 *behind* NovaFix instead.

#### Ask the person

- Which GPU generation. RTX 50 uses NVIDIA's own `nvngx_dlssnr.dll`. RTX 20, 30 and 40 need the compatibility build. The four accepted hashes are in [Downloads](#downloads).
- They obtain `nvngx_dlssnr.dll` themselves and put it in `$SRC`. You hash it. On a mismatch, stop and don't install it.
- Permission for each of the four public downloads: name the file, the source page and the size.
- Whether their keyboard has a Home key, for ReShade's overlay. Without one, use `34` (Page Down) for `KeyOverlay`.

#### Preconditions

- Stages 3 and 9 are done: `BIN\d3d9.dll` is NovaFix, and `BIN\ReShade` exists (or this stage creates a minimal one).
- `preflight.ps1` has run, so a backup exists.
- 7-Zip is installed (`$Z` in `helpers.ps1`). The ReShade installer must be opened as an archive, never run.
- The game and `dlss5-feed-host64` are not running.

#### As one script

`stage10-dlss5-chain.ps1` does 10a to 10d below, with hash checks first. Read it, then run it block by block and stop at the first error. The steps below are the same work by hand, with the reason for each value.

<div class="note warn">

**About the DLSS 5 model file.** `nvngx_dlssnr.dll` is NVIDIA's. Nobody may redistribute it, and this guide doesn't link to a copy. NVIDIA's own file runs on RTX 50 cards only. RTX 20, 30 and 40 cards need the community "compatibility" build, which is shared in the RenoDX Discord. The [Feeder's README](https://github.com/jlrouzies-fr/DLSS5-Feeder#readme) and the [fork's install notes](https://github.com/wilsjo2/OptiScaler-DLSSNR-PreSR-Multipass/blob/HEAD/INSTALL-DLSSNR.md) explain where.

That build is modified and unsigned, so the hash is your only proof of what you have. Check it before you use it, and don't use a file whose hash you can't match to a published one.

</div>

#### 10a. dgVoodoo2, chained behind NovaFix

1. From the dgVoodoo2 zip, copy `MS\x86\D3D9.dll` into `BIN` and rename it **`d3d9_chain.dll`**. NovaFix looks for that name and loads it after itself.
2. Copy `dgVoodoo.conf` and `dgVoodooCpl.exe` into `BIN` too.
3. Open `dgVoodoo.conf` in a text editor and set these values:

| Section | Key | Value | Why |
|---|---|---|---|
| `[General]` | `OutputAPI` | `d3d11_fl11_0` | DirectX 11 output |
| `[DirectX]` | `DisableAndPassThru` | `false` | `true` switches dgVoodoo2 off |
| `[DirectX]` | `VideoCard` | `internal3D` | Its most capable virtual card |
| `[DirectX]` | `VRAM` | `1024` | The default 256 MB causes out-of-memory crashes |
| `[DirectX]` | `dgVoodooWatermark` | `true` for now | A logo in the corner proves it's active. Set it to `false` once everything works. |

#### 10b. ReShade, as dxgi.dll

1. Right-click the ReShade add-on installer and open it **with 7-Zip as an archive**. Don't run it.
2. Extract `ReShade32.dll` and `ReShade64.dll`.
3. Copy `ReShade32.dll` into `BIN` and rename it **`dxgi.dll`**.
4. Create `BIN\ReShade.ini` so ReShade finds the folder from stage 9. A minimal one:

```ini
[GENERAL]
EffectSearchPaths=.\ReShade\reshade-shaders\Shaders\**
TextureSearchPaths=.\ReShade\reshade-shaders\Textures\**
PresetPath=.\ReShade\DLSS5.ini
PreprocessorDefinitions=RESHADE_DEPTH_LINEARIZATION_FAR_PLANE=1000.0,RESHADE_DEPTH_INPUT_IS_UPSIDE_DOWN=0,RESHADE_DEPTH_INPUT_IS_LOGARITHMIC=0,RESHADE_DEPTH_INPUT_IS_REVERSED=0,DLSS5_MV_PROVIDER=5

[INPUT]
KeyOverlay=36,0,0,0
```

`KeyOverlay=36` is the Home key. On a keyboard without one, use `34` for Page Down. If you already had a `ReShade.ini`, keep it and only prefix its `.\` paths with `.\ReShade\` and add `DLSS5_MV_PROVIDER=5` to the end of the existing `PreprocessorDefinitions` line.

When carrying an existing `BIN\ReShade\ReShade.ini` over to `BIN\ReShade.ini`:

- Copy it to `BIN\ReShade.ini`. ReShade as `dxgi.dll` reads its ini from next to the DLL.
- Prefix `.\` with `.\ReShade\` in these keys only: `EffectSearchPaths`, `TextureSearchPaths`, `PresetPath`, `CurrentPresetPath`, `PresetFiles`, `PresetSearchPaths`, `PresetShortcutPaths`. Skip lines that already contain `.\ReShade\`.
- Append `,DLSS5_MV_PROVIDER=5` to the existing `PreprocessorDefinitions=` line. A define on a line of its own is silently ignored. Watch line endings: a regex that matches `$` before a `CRLF` can put the define on the next line. Read and write the file line by line, as the script does.
- Rename `BIN\ReShade\d3d9.dll` to `d3d9.dll.disabled-by-dlss5`, so NovaFix doesn't load a second, DirectX 9 ReShade. Preset shortcuts (for example <kbd>Ctrl</kbd>+<kbd>1</kbd> to <kbd>4</kbd>) keep working.

<div class="note warn">

**It must be the add-on build.** The standard ReShade refuses unsigned add-ons, and its log then says `only limited add-on support`. The add-on build is meant for single-player games, which is what this is.

</div>

#### 10c. The Feeder

1. From the Feeder zip, copy `dlss5-feed.addon32` into `BIN`.
2. Copy `reshade-shaders\Shaders\DLSS5_Feed.fx` into `BIN\ReShade\reshade-shaders\Shaders`. That folder also needs ReShade's standard `ReShade.fxh` and `ReShadeUI.fxh`, which every shader pack includes.
3. In your preset file, put `DLSS5_Feed@DLSS5_Feed.fx` **first** in both the `Techniques=` and `TechniqueSorting=` lines, so DLSS 5 runs before your colour effects. With no preset of your own, create `BIN\ReShade\DLSS5.ini`:

```ini
PreprocessorDefinitions=DLSS5_MV_PROVIDER=5
Techniques=DLSS5_Feed@DLSS5_Feed.fx
TechniqueSorting=DLSS5_Feed@DLSS5_Feed.fx
```

#### 10d. The 64-bit helper

1. Create the folder `BIN\host64`. Everything 64-bit goes here and nowhere else.
2. From the Feeder zip: `host64\dlss5-feed-host64.exe`. It must come from the same release as the add-on: the two talk over a versioned protocol, and a mismatched pair doesn't connect.
3. `ReShade64.dll` from step 10b, renamed **`dxgi.dll`**.
4. From the OptiScaler fork: `OptiScaler.dll` renamed **`winmm.dll`**, the `OptiScaler` folder and `OptiScaler.ini`. Don't run its setup script.
5. Your hash-checked `nvngx_dlssnr.dll`, and optionally `nvngx_dlss.dll`.
6. Edit `host64\OptiScaler.ini`:

| Section | Key | Value | Meaning |
|---|---|---|---|
| `[Upscalers]` | `Dx12Upscaler` | `dlss` | Use NVIDIA DLSS for the base pass |
| `[DlssNr]` | `Enabled` | `true` | DLSS 5 on |
| `[DlssNr]` | `Preset` | `2` | The newer, smaller model in 310.9. Ignored by 310.8, which has one model. |
| `[DlssNr]` | `Style` | `2` | Cinematic. 0 is Standard, 1 is Natural. |
| `[DlssNr]` | `WorkingScale` | `0.75` | The model works at 75% resolution. See [tuning](#tuning). |
| `[Log]` | `LogToFile`, `LogLevel` | `true`, `2` | Needed for the checks in stage 11 |

Leave these at the values the fork ships with, and check them:

| Section | Key | Value | Why |
|---|---|---|---|
| `[DlssNr]` | `Intensity`, `LocalStructure`, `LocalTone`, `SkinStructure`, `AutoMask` | defaults | Tuning is the person's choice, in the <kbd>Alt</kbd>+<kbd>C</kbd> panel |
| `[DlssNr]` | `RunBeforeSR` | `auto` | |
| `[DlssNr]` | `FinishedPicture` | `false` | `true` applies DLSS 5 to the helper's own hidden window |
| `[ProcessFilter]` | `TargetProcessName` | `auto` | An `OptiScaler.ini` copied from another game carries that game's name here and switches OptiScaler off. Never reuse one. |

The Feeder writes `BIN\dlss5-feed.cfg` on first launch. Leave its defaults: `mode=2` (full DLSS path), `work_resolution=100`, `hdr=-1` (automatic), `host_window=0`. Don't lower `work_resolution` to gain speed: it shrinks the whole frame. Lower `WorkingScale` above instead, which keeps the image sharp. `host_window=1` gives the helper a visible window, which is only useful for debugging.

#### Verify the files

```powershell
'd3d9_chain.dll', 'dgVoodoo.conf', 'dxgi.dll', 'ReShade.ini', 'dlss5-feed.addon32',
'ReShade\reshade-shaders\Shaders\DLSS5_Feed.fx', 'host64\dlss5-feed-host64.exe', 'host64\dxgi.dll',
'host64\winmm.dll', 'host64\OptiScaler.ini', 'host64\nvngx_dlssnr.dll' | ForEach-Object {
  "{0}  {1}" -f $(if (Test-Path (Join-Path $BIN $_)) { 'OK  ' } else { 'MISS' }), $_
}
Test-Path "$BIN\ReShade\d3d9.dll"                                         # must be False
Select-String "$BIN\ReShade.ini" -Pattern '^PreprocessorDefinitions=.*DLSS5_MV_PROVIDER=5'   # one match
Get-ChildItem "$BIN\host64\renodx-dlss5*" -ErrorAction SilentlyContinue   # must be empty: one neural tool only
```

Compare installed files against the tested versions with the inventory at the end of this page.

#### Roll back

Delete `d3d9_chain.dll`, `dgVoodoo.conf`, `dgVoodooCpl.exe`, `dxgi.dll`, `ReShade.ini`, `dlss5-feed.addon32`, `dlss5-feed.cfg` and `host64` from `BIN`, and `DLSS5_Feed.fx` from the shaders folder. Rename `BIN\ReShade\d3d9.dll.disabled-by-dlss5` back to `d3d9.dll`, and restore the preset from the backup.

<div class="note">

**One neural tool only.** The helper folder must hold either the OptiScaler fork or a `renodx-dlss5` add-on, never both. Two together either cancel out or run DLSS 5 twice. A stock OptiScaler without the NR fork blocks DLSS 5 completely.

</div>
