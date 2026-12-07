---
edition: elden-ring
order: 2
title: ReShade, as an add-on host
short: ReShade (optional)
kind: runtime
authors: crosire
tested: "6.8.0, add-on build"
sources:
  - label: ReShade
    url: https://reshade.me/
check: "ReShade's overlay opens in game, and `GAME\\ReShade.log` exists."
---

Optional. ReShade isn't needed for DLSS 5, but the tested setup has it, and it changes one thing you will notice: the upscaler mod in stage 4 shows its menu inside ReShade's overlay.

1. Install the ReShade build **with full add-on support** for `eldenring.exe`, choosing DirectX 10/11/12. It installs as `GAME\dxgi.dll`.
2. You don't need any effect shaders. In the tested setup none are active.
3. Note your overlay key. On a keyboard without a Home key, set `KeyOverlay=34,0,0,0` (Page Down) in `GAME\ReShade.ini`.

If you use the **RenoDX** HDR add-on, it loads here too. It works with DLSS 5, but not together with frame generation. Stage 6 explains the choice.

Without ReShade, ERSS-FG draws its own overlay. That path was not tested for this guide.
