---
edition: ff13
order: 10
what: NVIDIA DLSS 5 neural rendering, through three community tools.
---

Don't use the Feeder's automatic installer. It overwrites NovaFix.

**The model file.** `nvngx_dlssnr.dll` is NVIDIA's and can't be shared here. RTX 50 cards use NVIDIA's own file. RTX 20, 30 and 40 cards need the community compatibility build from the RenoDX Discord. Check its hash against the [table below](#hashes) before you use it.

**Where every file goes**

| From | Put in | Rename to |
|---|---|---|
| dgVoodoo2: `MS\x86\D3D9.dll` | `BIN` | `d3d9_chain.dll` |
| dgVoodoo2: `dgVoodoo.conf`, `dgVoodooCpl.exe` | `BIN` | |
| ReShade add-on installer, opened with 7-Zip: `ReShade32.dll` | `BIN` | `dxgi.dll` |
| Feeder: `dlss5-feed.addon32` | `BIN` | |
| Feeder: `DLSS5_Feed.fx` | `BIN\ReShade\reshade-shaders\Shaders` | |
| Feeder: `host64\dlss5-feed-host64.exe` | `BIN\host64` | |
| ReShade installer: `ReShade64.dll` | `BIN\host64` | `dxgi.dll` |
| OptiScaler fork: `OptiScaler.dll` | `BIN\host64` | `winmm.dll` |
| OptiScaler fork: `OptiScaler` folder, `OptiScaler.ini` | `BIN\host64` | |
| Your `nvngx_dlssnr.dll` | `BIN\host64` | |

**Settings to change**

| File | Set |
|---|---|
| `BIN\dgVoodoo.conf` | `OutputAPI = d3d11_fl11_0`, `DisableAndPassThru = false`, `VideoCard = internal3D`, `VRAM = 1024` |
| `BIN\ReShade.ini` | Add `,DLSS5_MV_PROVIDER=5` to the end of the `PreprocessorDefinitions=` line. Same line, not a new one. |
| Your preset `.ini` | Put `DLSS5_Feed@DLSS5_Feed.fx,` at the start of `Techniques=` and `TechniqueSorting=` |
| `BIN\host64\OptiScaler.ini` | `Dx12Upscaler=dlss`, and under `[DlssNr]`: `Enabled=true`, `Preset=2`, `Style=2`, `WorkingScale=0.75` |

No `BIN\ReShade.ini` yet? The [AI agent setup](../agents/#stage-10) has a minimal one to copy, plus every detail behind these tables.
