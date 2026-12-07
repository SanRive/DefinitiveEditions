---
edition: elden-ring
order: 1
title: Launch without Easy Anti-Cheat
short: Offline launch
kind: prepare
authors: LukeYui (Seamless Co-op)
tested: "2.0.3"
sources:
  - label: Seamless Co-op, Nexus 510
    url: https://www.nexusmods.com/eldenring/mods/510
interactive: true
needsLogin: Nexus Mods
check: "The game starts from `ersc_launcher.exe` and shows the Seamless Co-op notice on the title screen."
---

Every mod in this guide is a DLL the game loads, and Easy Anti-Cheat refuses those. So the game has to start without it, which also means no official online play.

1. Install Seamless Co-op as its page describes: `ersc_launcher.exe` and the `SeamlessCoop` folder go in `GAME`, next to `eldenring.exe`.
2. From now on, start the game with `ersc_launcher.exe`. It uses its own save files (extension `.co2`), separate from your normal saves.
3. Back up `%APPDATA%\EldenRing` before going further.

<div class="note">

**No Seamless Co-op?** The tutorial this guide follows starts the game without anti-cheat through a Steam launch option instead. That route works for the mods, but it was not the one tested here.

</div>
