---
edition: elden-ring
order: 5
what: The DLSS 5 pass, hooked into ERSS's DLSS call.
---

1. Copy `OptiScaler.dll` into `GAME` and rename it **`winmm.dll`**. Copy the `OptiScaler` folder and `OptiScaler.ini` too. Don't run its setup script.
2. Copy `GAME\ERSS2\bin\nvngx_dlss.dll` to `GAME`.
3. Add your hash-checked `nvngx_dlssnr.dll` to `GAME`. RTX 20, 30 and 40 need the compatibility build from the RenoDX Discord.
4. In `OptiScaler.ini` set `Dx12Upscaler=dlss`, and under `[DlssNr]`: `Enabled=true`, `RunBeforeSR=true`, `FinishedPicture=false`, `Passes=1`.
