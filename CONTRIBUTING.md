# Contributing

Corrections and new editions are welcome. The bar is the same for both: everything in a guide has
to come from a real install.

## Correcting a guide

- Wrong step, dead link, new mod version: edit the stage file in `src/content/stages/<game>/` (for agents) and
  `src/content/guide/<game>/` (for people), or
  the data file `src/data/<game>.ts`, and say in the pull request what you tested and on what
  hardware.
- New hash for a newer release: keep the tested version and its hash accurate. Don't replace a
  hash with one you haven't checked against the author's own release page.

## Adding a game

1. **Do the install for real**, and keep notes: versions, file names, hashes, the log lines that
   prove each step, and measured performance.
2. Add the slug to the `edition` enum in `src/content.config.ts` and to `EditionSlug` in
   `src/data/types.ts`.
3. Write the stages as `src/content/stages/<slug>/NN-name.md`. Each needs frontmatter:

   ```yaml
   edition: <slug>
   order: 1
   title: Start from a clean game
   short: Clean game            # label for the progress rail
   kind: prepare                # prepare | packed | runtime | windows | in-game | verify
   authors: Who made it
   tested: "1.2.3"
   sources:
     - label: Official page
       url: https://example.com/
   interactive: true            # true when a person has to do it
   check: How you know it worked.
   ```

4. Create `src/data/<slug>.ts` exporting an `Edition` (see `src/data/types.ts`), and add it to
   the list in `src/data/index.ts`.
5. Put any agent scripts in `public/<slug>/scripts/` and list them in `agent.scripts`.
6. **Give the game its own design**: a page at `src/pages/<slug>/index.astro` and a theme at
   `src/themes/<slug>.css`. Start from the game's own world (its colours, type and interface), not
   from another edition's theme. Add a plate for it in `src/themes/home.css`.
7. Run `npm run build`, then check the page on a phone-sized screen.

## Rules for content

- Link only to official pages: the author's own repository, mod page or site.
- Credit every author by name in the edition's `credits`.
- No binaries and no re-hosted files of any kind.
- No personal data: generic paths, no usernames or IDs.
- If a step asks the reader to weaken a security setting, say plainly what the risk is and that
  the choice is theirs. Never present it as routine.
- List what you did not test in `agent.notTested`.
