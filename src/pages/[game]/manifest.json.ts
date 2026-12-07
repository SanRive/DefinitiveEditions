import type { APIRoute } from 'astro';
import { editions, getEdition } from '../../data';
import { buildManifest } from '../../lib/manifest';
import { getStages } from '../../lib/site';

export function getStaticPaths() {
  return editions.map((e) => ({ params: { game: e.slug } }));
}

export const GET: APIRoute = async ({ params, site }) => {
  const edition = getEdition(params.game!);
  const stages = await getStages(edition.slug);
  return new Response(JSON.stringify(buildManifest(edition, stages, site), null, 2), {
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
  });
};
