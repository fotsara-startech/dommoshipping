import type { APIRoute } from 'astro';
import { siteUrl, isPreview } from '../data/env';

/**
 * robots.txt genere selon le contexte de build.
 *
 * Sur la preversion, on autorise volontairement l'exploration : une balise
 * noindex ne sert a rien si le robot n'a pas le droit de lire la page.
 * Interdire l'exploration ferait l'inverse de ce qu'on cherche — Google
 * pourrait afficher l'URL sans jamais voir le noindex.
 */
export const GET: APIRoute = () => {
  const body = isPreview
    ? ['User-agent: *', 'Allow: /', '', '# Preversion : toutes les pages sont en noindex.', ''].join('\n')
    : ['User-agent: *', 'Allow: /', '', `Sitemap: ${siteUrl}/sitemap-index.xml`, ''].join('\n');

  return new Response(body, {
    headers: { 'content-type': 'text/plain; charset=utf-8' },
  });
};
