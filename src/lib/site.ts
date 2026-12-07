import fs from 'node:fs';
import path from 'node:path';
import { getCollection, type CollectionEntry } from 'astro:content';
import type { Edition } from '../data/types';

export const REPO_NAME = 'DefinitiveEditions';

// Internal links have to respect the base path the site is deployed under.
export function link(to: string): string {
  const base = import.meta.env.BASE_URL.replace(/\/$/, '');
  return `${base}/${to.replace(/^\//, '')}`;
}

export function absolute(to: string, site: URL | undefined): string {
  return new URL(link(to), site ?? 'http://localhost:4321').href;
}

export type Stage = CollectionEntry<'stages'>;

export async function getStages(slug: Edition['slug']): Promise<Stage[]> {
  const all = await getCollection('stages', (entry) => entry.data.edition === slug);
  return all.sort((a, b) => a.data.order - b.data.order);
}

// Agent scripts live in public/<slug>/scripts so they are served as plain files
// and can be shown on the page from the same source.
export function readScript(slug: string, file: string): string {
  return fs.readFileSync(path.join(process.cwd(), 'public', slug, 'scripts', file), 'utf8').replace(/\r\n/g, '\n').trimEnd();
}

export type GuideStep = CollectionEntry<'guide'>;

export async function getGuideSteps(slug: Edition['slug']): Promise<GuideStep[]> {
  const all = await getCollection('guide', (entry) => entry.data.edition === slug);
  return all.sort((a, b) => a.data.order - b.data.order);
}

// The four pages every edition has.
export function editionPages(slug: Edition['slug']) {
  return [
    { id: 'overview', label: 'Overview', hint: 'What you get', href: link(`${slug}/`) },
    { id: 'guide', label: 'Install guide', hint: 'Short steps, for you', href: link(`${slug}/guide/`) },
    { id: 'play', label: 'Play and fix', hint: 'Keys, tuning, problems', href: link(`${slug}/play/`) },
    { id: 'agents', label: 'AI agent setup', hint: 'The full runbook', href: link(`${slug}/agents/`) },
  ] as const;
}
export type PageId = ReturnType<typeof editionPages>[number]['id'];

export const kindLabel: Record<Stage['data']['kind'], string> = {
  prepare: 'preparation',
  packed: 'rewrites game files',
  runtime: 'runtime files',
  windows: 'Windows setting',
  'in-game': 'in-game setting',
  verify: 'check',
};
