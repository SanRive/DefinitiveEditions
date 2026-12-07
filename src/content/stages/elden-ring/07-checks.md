---
edition: elden-ring
order: 7
title: Check that it is really running
short: Checks
kind: verify
authors: Three logs, read in order
interactive: true
check: "All three logs contain their line while you stand in the world."
---

A sharper picture isn't proof. These logs are. Read them in this order, while the game is running and you are in the world.

| Log | Must contain | If it doesn't |
|---|---|---|
| `GAME\ERSS2\ERSS2Loader.log` | `"ERSS-FG.dll" handle:` with a non-zero number | Windows blocked or removed the file. See stage 3. |
| `GAME\ERSS2\ERSS-FG.log` | `Creating DLSS feature handle`, and `Enabling DLSS-G` with frame generation | DLSS isn't selected in the ERSS window, or the game wasn't restarted |
| `GAME\OptiScaler.log` | `DLSS-NR: feature created`, then `DLSS-NR GPU window` lines | The model file is missing or wrong for your GPU. This log names the error. |

The `DLSS-NR GPU window` lines report what DLSS 5 costs per frame, for example `model mean 8.5 ms`. That number, against the 16.7 ms a 60 fps frame allows, tells you whether to lower the quality level.

Two things can look like failures and are not: ERSS's `EXE is newer than supported version` warning, and an `Assertion failed (baseRefCount == 0)` line when you quit.
