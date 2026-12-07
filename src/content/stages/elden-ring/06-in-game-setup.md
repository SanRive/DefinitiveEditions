---
edition: elden-ring
order: 6
title: Switch it on in game
short: In-game setup
kind: in-game
authors: Settings that exist only inside the game
interactive: true
check: "`GAME\\ERSS2\\ERSS-FG.toml` shows `ScalingMode = \"DLSS\"`, and after the restart the ERSS log says `Enabling DLSS-G`."
---

DLSS 5 stays idle until the game is actually using DLSS, and that switch lives in ERSS-FG's in-game window.

1. Start the game with `ersc_launcher.exe` and **load into the world**. DLSS 5 doesn't run on the title screen.
2. Open ReShade's overlay. Two ERSS windows open with it: "ERSS-FG" and "ERSS-FG Advanced Settings".
3. In the ERSS-FG window, set **Super Resolution** to **NVIDIA DLSS**.
4. Set **Quality Level** to **Quality**. Balanced or Performance give more headroom. Avoid DLAA.
5. Set **Frame Generation** to **DLSS-G** if you have an RTX 40 or newer. Leave "DLSS-G FPS Limit" on.
6. For HDR: tick **HDR** in the ERSS window and set **HDR Brightness** near your display's peak. If you use RenoDX, untick it in ReShade's Add-ons tab.
7. **Restart the game.** Frame generation only starts after a restart.
8. Back in the world, open the OptiScaler menu (Page Up, or Insert) and check that **DLSS Neural Rendering** is enabled with one pass.

The settings used in the tested setup:

| ERSS setting | Value |
|---|---|
| Super Resolution, Quality Level, Render Preset | NVIDIA DLSS, Quality (1708x960 at 1440p), K |
| Frame Generation | DLSS-G, one generated frame, FPS limit on |
| Reflex | On |
| HDR, brightness | On, 1081 nits for that display |
| GI Glitch Mitigation | On |
| Remove 60 FPS Limit | Off. Frame generation doubles what you see instead. |

<div class="note">

**Two HDR routes, pick one.** With frame generation: ERSS HDR on, RenoDX off. Without frame generation: RenoDX's HDR works well with DLSS 5, with ERSS HDR off.

</div>
