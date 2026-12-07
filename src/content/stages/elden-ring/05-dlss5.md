---
edition: elden-ring
order: 5
title: The DLSS 5 fork of OptiScaler
short: DLSS 5 fork
kind: runtime
authors: wilsjo2, on the work of Dagherbou and the OptiScaler team
tested: "v0.8.10"
sources:
  - label: OptiScaler DLSS-NR fork, release v0.8.10
    url: https://github.com/wilsjo2/OptiScaler-DLSSNR-PreSR-Multipass/releases/tag/v0.8.10
  - label: The fork's install notes
    url: https://github.com/wilsjo2/OptiScaler-DLSSNR-PreSR-Multipass/blob/HEAD/INSTALL-DLSSNR.md
check: "`GAME\\OptiScaler.log` says `OptiScaler working as winmm.dll` after a launch."
---

OptiScaler sits between a game and its upscaler. This fork adds the DLSS 5 neural rendering pass to it. Here it intercepts the DLSS call that ERSS-FG makes.

1. Download `OptiScaler-NR-v0.8.10.zip` and check its hash. Use the latest **stable** release, not a pre-release.
2. Copy `OptiScaler.dll` into `GAME` and rename it **`winmm.dll`**. Not `dxgi.dll`, which is ReShade's, and not `d3d12.dll`, which is ERSS's. Don't run the package's `setup_windows.bat`: it wants `dxgi.dll`.
3. Copy the `OptiScaler` folder and `OptiScaler.ini` into `GAME` too.
4. Copy `GAME\ERSS2\bin\nvngx_dlss.dll` to `GAME\nvngx_dlss.dll`. OptiScaler looks for DLSS next to itself.
5. Put your hash-checked `nvngx_dlssnr.dll` in `GAME`.
6. Edit `GAME\OptiScaler.ini`:

| Section | Key | Value | Meaning |
|---|---|---|---|
| `[Upscalers]` | `Dx12Upscaler` | `dlss` | Pass the game's DLSS call on to NVIDIA DLSS |
| `[DlssNr]` | `Enabled` | `true` | DLSS 5 on |
| `[DlssNr]` | `RunBeforeSR` | `true` | Run DLSS 5 before the upscale, on the smaller frame |
| `[DlssNr]` | `FinishedPicture` | `false` | Finished-picture mode does not work in this game |
| `[DlssNr]` | `Passes` | `1` | Each extra pass costs as much again |
| `[DlssNr]` | `Preset` | `2` | Only with a 310.9 model file: the newer small model |
| `[DlssNr]` | `ToggleKey` | `0x75` | F6 turns DLSS 5 on and off |
| `[Menu]` | `ShortcutKey` | `0x21` | Page Up opens the menu. Leave it at `auto` to keep Insert. |
| `[Log]` | `LogToFile`, `LogLevel` | `true`, `2` | Needed for the checks in stage 7 |

<div class="note warn">

**About the DLSS 5 model file.** `nvngx_dlssnr.dll` is NVIDIA's. Nobody may redistribute it, and this guide doesn't link to a copy. NVIDIA's own file runs on RTX 50 cards only. RTX 20, 30 and 40 cards need the community "compatibility" build, shared in the RenoDX Discord; the fork's install notes say where. That build is modified and unsigned, so check its hash against the [downloads table](#downloads) before you use it.

</div>

<div class="note">

**Why not OptiScaler alone?** Its "finished picture" mode sounds like it should work in any game. It doesn't here: even that mode collects depth and motion data at the point where a game calls its upscaler, and the unmodified game never does. ERSS-FG is what makes that call.

</div>
