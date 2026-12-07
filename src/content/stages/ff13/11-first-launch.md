---
edition: ff13
order: 11
title: First launch checks
short: First launch checks
kind: verify
authors: Five logs, read in order
interactive: true
check: "All five logs contain their line, and the Alt+C panel says **running**."
---

Start the game from Steam (`Start-Process "steam://rungameid/292120"`, or ask the person). The first launch compiles the Feeder's shader, which takes about 20 seconds, and the helper starts about 7 seconds after the first frame. Wait until the person is past the title screen, then read the logs from the outside in. The first one that fails tells you which link in the chain is broken. All of them are rewritten at every launch, and they stay open while the game runs, so read them with `Read-Shared` from `helpers.ps1`, or run `verify.ps1`, which does all of this and prints PASS or FAIL.

| Log | Must contain | If it doesn't |
|---|---|---|
| `BIN\NovaFix.log` | `D3D9 renderer: chain` | `d3d9_chain.dll` is missing or misnamed, or a `ReShade\d3d9.dll` is still present. A line `renderer: reshade (…ReShade\d3d9.dll)` means the old ReShade won. |
| `BIN\ReShade.log` | `Registered add-on "DLSS 5 Feed` | Wrong ReShade build (`only limited add-on support`), or the add-on isn't in `BIN` |
| `BIN\dlss5-feed.log` | `technique found`, then `host connected` | `technique MISSING` for longer than about 20 seconds: `DLSS5_Feed` isn't enabled in the active preset. No `host connected`: the helper folder is incomplete, or the add-on and helper come from different releases. |
| `BIN\host64\dlss5-feed-host.log` | `neural model (feature 18) loaded` | The DLSS 5 file is missing or wrong for the GPU |
| `BIN\host64\OptiScaler.log` | `DLSS-NR: feature created` | Same as above. This log names the exact error, for example `0xbad00001` for NVIDIA's own file on an RTX 20, 30 or 40. |

Then the person presses <kbd>Alt</kbd>+<kbd>C</kbd>. The DLSS 5 Feeder panel should say **running**, with a GPU time and frame rate under it. Toggling **Neural rendering** and pressing **Apply** shows the difference.

#### Cost and frame rate

`host64\OptiScaler.log` logs lines like `DLSS-NR GPU window: … model mean X ms`, and `dlss5-feed.log` logs a frame rate every 600 frames. `verify.ps1` prints the last of each. Tested: about 8 ms and about 38 fps at `WorkingScale=0.75` on an RTX 4070 Laptop at 2560x1440.

#### Live tuning

The v0.8.93 fork re-reads `[DlssNr]` in `host64\OptiScaler.ini` about every 200 ms. To try a value: `Set-IniValue "$BIN\host64\OptiScaler.ini" DlssNr WorkingScale 0.5`, wait about 25 seconds, then read the next two `DLSS-NR GPU window` lines. Changing `Preset` or `Style` rebuilds the model, with a pause of about 2 seconds. Report numbers; let the person judge the look.

#### Messages to ignore

- The Feeder's warning that the scene uses a multisampled depth buffer ReShade can't read. NovaFix's MSAA causes it; the motion estimator works from the picture instead, and DLSS 5 itself doesn't use depth.
- The helper's `consumer did not intercept` line. It's a false alarm with this fork. `OptiScaler.log` is the authority.

#### Finish

1. With everything passing, set `dgVoodooWatermark` back to `false` in `BIN\dgVoodoo.conf`, with the game closed.
2. Give the person the report described at the end of this page.
