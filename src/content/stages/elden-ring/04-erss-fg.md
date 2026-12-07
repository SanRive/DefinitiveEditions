---
edition: elden-ring
order: 4
title: ERSS-FG, the upscaler mod
short: ERSS-FG
kind: runtime
authors: huutaiii
tested: "4.14.1, the free release"
sources:
  - label: Free release post on Patreon
    url: https://www.patreon.com/posts/125972766
interactive: true
needsLogin: Patreon (free account)
check: "`GAME\\ERSS2\\ERSS2Loader.log` shows a line with `\"ERSS-FG.dll\" handle:` followed by a number that is not all zeros, and `ERSS-FG.dll` is still in `GAME` after the game has started."
---

ERSS-FG replaces the game's anti-aliasing with real NVIDIA DLSS and adds DLSS frame generation, Reflex and HDR output. It is the piece that gives DLSS 5 something to hook into, along with the game's own depth and motion vectors.

1. From the Patreon post, download **`ERSS-FG-v4.14.1-Release.7z`** and **`ERSS-Addon-RemoveFrameTimeConstraint-v0.1.0-Release.7z`**. Take the free 4.x release, not the paid early-access builds.
2. Check the archive hashes against the [downloads table](#downloads).
3. Extract both with **7-Zip**. The password is the author's name, `huutaiii`. Windows' built-in extractor can't decrypt them and silently writes blank files of the right size.
4. Copy into `GAME`: `D3D12.dll`, `ERSS-FG.dll`, `ERSSReShadeStub.addon` and the `ERSS2` folder.
5. Copy the add-on's `ERSS2\addons\RemoveFrameTimeConstraint.dll` into `GAME\ERSS2\addons`. It lets the game run correctly above 60 fps.
6. Start the game once. If Windows blocks or removes `ERSS-FG.dll`, go back to stage 3.

<div class="note">

**The version warning is expected.** ERSS-FG 4.14.1 was built for an older game version and logs `EXE is newer than supported version`. It works with 1.17.2 anyway. A future game update may break it until ERSS is updated.

</div>
