import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

// One Markdown file per install stage: src/content/stages/<edition>/<nn>-<name>.md
const stages = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/stages' }),
  schema: z.object({
    edition: z.enum(['ff13', 'elden-ring']),
    order: z.number().int().positive(),
    title: z.string(),
    // short label for the progress rail
    short: z.string(),
    // packed  = an installer rewrites the game's packed data once
    // runtime = files placed next to the game, nothing rewritten
    // windows = a Windows setting the person changes themselves
    kind: z.enum(['prepare', 'packed', 'runtime', 'windows', 'in-game', 'verify']),
    authors: z.string().optional(),
    tested: z.string().optional(),
    sources: z.array(z.object({ label: z.string(), url: z.string().url() })).default([]),
    // true when a person has to do it: interactive installers, logins, in-game menus
    interactive: z.boolean().default(false),
    needsLogin: z.string().optional(),
    // one sentence: how you know the stage worked (inline Markdown)
    check: z.string().optional(),
    // for agents: what to back up before the stage, and which paths it writes
    backup: z.array(z.string()).default([]),
    changes: z.array(z.string()).default([]),
  }),
});

// The short version of each stage, written for people: src/content/guide/<edition>/<nn>-<name>.md
// Title, sources and check come from the matching stage above, so they are written once.
const guide = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/guide' }),
  schema: z.object({
    edition: z.enum(['ff13', 'elden-ring']),
    order: z.number().int().positive(),
    // one line: what this stage gives you
    what: z.string(),
  }),
});

export const collections = { stages, guide };
