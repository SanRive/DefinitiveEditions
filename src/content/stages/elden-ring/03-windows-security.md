---
edition: elden-ring
order: 3
title: Decide about Windows security
short: Windows security
kind: windows
authors: A decision only you can make
interactive: true
check: "You have decided, knowingly, whether to let `ERSS-FG.dll` run on this PC."
---

Read this stage before you download anything. The upscaler mod in stage 4 is a closed-source, unsigned, packed DLL that few people download. Windows treats that combination as suspicious, twice over.

| Windows feature | What it does to `ERSS-FG.dll` | What we saw |
|---|---|---|
| **Smart App Control** | Blocks it from loading at all | An error box at launch: "ERSS-FG.dll is either not designed to run on Windows", code `0xc0e90007` |
| **Microsoft Defender** | Removes the file when the game loads it | Detection name `Trojan:Win32/Ravartar!rfn`. Older ERSS archives were flagged as `Trojan:Win32/Kepavll!rfn`. |

**What that means.** Detection names ending in `!rfn` are reputation-based: they fire on rare, new, unsigned files rather than on known malicious code. That fits a niche mod, and other ERSS users report the same thing. But ERSS-FG is closed-source, so nobody outside its author can prove what it does. This guide cannot tell you it is safe. The people who wrote this guide chose to trust it. You have to make your own choice.

**If you decide not to trust it,** stop here. There is no other tested way to run DLSS 5 in this game version.

**If you decide to trust it,** these are the two changes, and you make them yourself in Windows Security:

1. **Smart App Control:** Windows Security, App & browser control, Smart App Control settings, Off. On many Windows 11 builds it cannot be turned back on without resetting Windows. Read what that page says before you click.
2. **Defender:** keep real-time protection **on**. After stage 4, when Defender removes the file, open Windows Security, Virus & threat protection, Protection history, find the entry for `ERSS-FG.dll` and choose **Actions, Allow on device**. Then extract the file again.

<div class="note warn">

**If the entry has no Allow button.** That happens when Defender deleted the file instead of quarantining it. The same allow rule can be added from an administrator PowerShell window, for that one detection only:

```powershell
Add-MpPreference -ThreatIDDefaultAction_Ids 2147965211 -ThreatIDDefaultAction_Actions Allow
```

`2147965211` is Defender's ID for `Trojan:Win32/Ravartar!rfn`. Check that the name in your own Protection history matches before you run it. Don't turn real-time protection off instead: that leaves the whole PC unprotected, and Windows turns it back on by itself and deletes the file again.

</div>

To undo it later: Windows Security, Virus & threat protection, Allowed threats, remove the entry.
