---
edition: elden-ring
order: 3
what: A decision about whether to let an unsigned, closed-source mod run.
---

The upscaler in stage 4 is closed-source and unsigned. **Smart App Control** blocks it, and **Defender** flags it as `Trojan:Win32/Ravartar!rfn`, a reputation-based detection. Nobody outside its author can prove what it does.

- **Don't trust it?** Stop here. There's no other tested route.
- **Trust it?** In Windows Security, turn Smart App Control off (often permanent), keep Defender on, and after stage 4 use **Protection history, Allow on device** for that one file.

The [AI agent setup](../agents/#stage-3) has the full explanation and the fallback if there's no Allow button.
