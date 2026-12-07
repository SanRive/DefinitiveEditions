# Notes for AI agents

There are two different jobs an agent can have with this project. Work out which one you are doing.

## 1. Helping someone install an edition on their PC

Don't work from this repository's source. Use the published site:

1. Read `/llms.txt` on the site. It lists every edition.
2. Read that edition's `/<game>/agent.md` in full before doing anything. It has the rules, the
   stages, the scripts and the log checks.
3. Use `/<game>/manifest.json` for exact values: SHA-256 hashes, file names, log strings.

The rules in each runbook are binding. In short:

- Confirm paths with the person. Make sure the game is closed before changing files, and never
  kill it.
- Back up before each stage.
- Ask before every download, and verify every listed hash. Stop on a mismatch.
- Never download the DLSS 5 model file (`nvngx_dlssnr.dll`). The person supplies it and you
  verify its hash.
- Interactive installers, logins and in-game menus are the person's job.
- Never change Windows security settings, add antivirus exclusions, or restore quarantined files.
  If antivirus flags something, stop and report it.
- A stage is done only when its check passes. Say what you could not check.

## 2. Editing this repository

- **Never invent facts.** Versions, hashes, log strings and measurements in a guide must come
  from a real install. If something was not tested, add it to `agent.notTested` in the edition's
  data file instead of guessing.
- **Verify links and credits** against the author's own page before adding them.
- **No binaries, ever.** No game files, mods, DLLs, archives or NVIDIA runtimes. `.gitignore`
  blocks the common extensions; don't work around it.
- **No personal data.** Use generic paths such as `<Steam library>\steamapps\common\...`. No
  usernames, Steam IDs, passwords or machine names.
- **One source of truth.** Each edition has four pages: overview, install guide (for people),
  play and fix, and AI agent setup. Stage prose is written twice, on purpose:
  `src/content/stages/<game>/` is the full version for agents (procedure, verify commands,
  rollback, plus `backup` and `changes` in the frontmatter), and `src/content/guide/<game>/` is
  the short version for people. Titles, sources and checks live only in the agent file. When a
  stage changes, update both. Structured facts live in `src/data/<game>.ts`. The pages,
  `agent.md` and `manifest.json` are generated from these, so never hand-edit generated output.
- **Keep the people's guide short.** A few numbered steps per stage, the tested choice in one
  line, and the official page linked. Detail, reasons and commands go in the agent version.
- **Comparison screenshots** go in `public/<game>/compare/`, named in the edition's
  `comparisons` list (`vanilla` and `edition` file names). Until both exist, the page shows an
  empty, labelled frame.
- **Data strings use a small inline-Markdown subset** (see `src/lib/inline.ts`): backtick code,
  `**bold**`, `[label](url)` and `{{kbd:Key}}`. Windows paths inside TypeScript strings need
  doubled backslashes.
- **Each game keeps its own design.** A new edition gets its own page file and its own theme
  file. Don't restyle one game by editing another game's theme.
- **Scripts must be safe to read and run in pieces.** They never change security settings, never
  download the DLSS 5 model, and stop with a clear message instead of working around a problem.
- Run `npm run build` before you finish. It must pass.
