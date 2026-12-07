# Definitive Editions

Tested, step-by-step guides for rebuilding PC games into the versions they should have been:
engine fixes, HD assets and NVIDIA DLSS 5 neural rendering.

Every guide is written twice. There is a page for the person doing the install, and a runbook
and manifest for the AI agent helping them. Both come from the same source files, so they can't
drift apart.

## Editions

| Game | What the guide builds | Stages |
|---|---|---|
| **Final Fantasy XIII** | NovaFix, HD models and textures, all 106 HD cutscenes, HD fonts and GUI, and DLSS 5 running inside a 32-bit DirectX 9 game | 11 |
| **Elden Ring** | DLSS upscaling, DLSS frame generation, HDR and DLSS 5 in a game that ships with none of them. Offline only. | 7 |

Each edition has its own visual design. The home page shows them side by side.

## What each edition publishes

| Path | For | Contents |
|---|---|---|
| `/<game>/` | People | The guide: how it works, requirements, downloads with hashes, numbered stages with a check each, tuning, troubleshooting, removal, credits |
| `/<game>/agent.md` | AI agents | The whole guide as one Markdown runbook, with the rules, the PowerShell scripts and the log checks |
| `/<game>/manifest.json` | AI agents | The same facts as data: stages, downloads with SHA-256, scripts, checks, what was not tested |
| `/<game>/scripts/*.ps1` | AI agents | The PowerShell scripts as plain files |
| `/llms.txt` | AI agents | An index of every edition's machine-readable files |

## Principles

- **Official sources only.** Every download links to its author's own page. This repository hosts
  no game files, no mods and no NVIDIA software, and `.gitignore` refuses binaries.
- **A hash for every pinned file**, so readers know they have the file that was tested.
- **A check for every stage**: a log line or a visible result that proves it worked.
- **What was not tested is listed**, not implied.
- **Security decisions stay with the reader.** Where Windows objects to a mod, the guide explains
  why and what the choice means. Agents are told never to change security settings.
- **Credit goes to the makers.** Every author is named and linked in each edition.

## Stack

[Astro](https://astro.build/) builds a fully static site.

- Stage text is Markdown, written twice: the full version for AI agents in
  `src/content/stages/<game>/`, and a short version for people in `src/content/guide/<game>/`.
- Everything structured (downloads, hashes, tuning tables, agent rules, credits) is one typed
  data file per game, in `src/data/`.
- The page, the runbook and the manifest are all generated from those two sources.
- Each game has four pages (overview, install guide, play and fix, AI agent setup), its own frame
  in `src/layouts/` and its own theme in `src/themes/<game>.css`.
- GitHub Actions builds the site and deploys it to GitHub Pages on every push to `main`.

```
src/
  content/stages/<game>/NN-name.md   full stage text for agents, with frontmatter (order, kind, authors, sources, check, backup, changes)
  content/guide/<game>/NN-name.md    short stage text for people (order, what)
  data/<game>.ts                     the edition's structured data
  data/types.ts                      the Edition type
  lib/manifest.ts                    builds manifest.json and agent.md
  lib/inline.ts                      the small inline-Markdown subset used in data files
  components/                        shared, unstyled building blocks
  layouts/<Game>Frame.astro          the edition's own frame and navigation
  pages/<game>/*.astro               overview, guide, play, agents
  components/AgentGuide.astro        the shared body of every AI agent setup page
  pages/[game]/agent.md.ts           runbook endpoint
  pages/[game]/manifest.json.ts      manifest endpoint
  pages/llms.txt.ts                  agent index
  themes/<game>.css                  the edition's own design
public/<game>/scripts/*.ps1          agent scripts, served as files and shown on the page
public/<game>/compare/               vanilla and edition screenshots (none yet)
```

## Run it locally

Needs Node.js 22.23.4 or newer.

```powershell
npm install
npm run dev
```

`npm run build` writes the static site to `dist/`.

## Add or correct a guide

See [CONTRIBUTING.md](CONTRIBUTING.md). AI agents working in this repository should read
[AGENTS.md](AGENTS.md) first.

## Licence and disclaimer

- Site code: [MIT](LICENSE).
- Guide text: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- The games, mods and tools the guides describe belong to their authors and keep their own
  licences. See the credits section of each edition.

These are fan-made guides. They are not affiliated with or endorsed by Square Enix, FromSoftware,
Bandai Namco, NVIDIA, or any mod author. All trademarks belong to their owners. DLSS 5 in games
that do not support it, and on GPUs NVIDIA has not enabled it for, is unofficial and experimental.
Mods change your game at your own risk.
