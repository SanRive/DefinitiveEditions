import type { APIRoute } from 'astro';
import { editions, getEdition } from '../../data';
import { buildRunbook } from '../../lib/manifest';
import { getStages } from '../../lib/site';

export function getStaticPaths() {
  return editions.map((e) => ({ params: { game: e.slug } }));
}

export const GET: APIRoute = async ({ params, site }) => {
  const edition = getEdition(params.game!);
  const stages = await getStages(edition.slug);
  return new Response(buildRunbook(edition, stages, site), {
    headers: { 'Content-Type': 'text/markdown; charset=utf-8' },
  });
};
