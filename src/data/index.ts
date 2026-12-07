import { ff13 } from './ff13';
import { eldenRing } from './elden-ring';
import type { Edition, EditionSlug } from './types';

export const editions: Edition[] = [ff13, eldenRing];

export function getEdition(slug: string): Edition {
  const found = editions.find((e) => e.slug === slug);
  if (!found) throw new Error(`Unknown edition: ${slug}`);
  return found;
}

export type { Edition, EditionSlug };
