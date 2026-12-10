/**
 * Contexte de build.
 *
 * SITE_URL permet de construire le meme site pour plusieurs domaines :
 * la production sur dommoshipping.com, la preversion de validation sur
 * nouveau.dommoshipping.com. Sans cette variable, les URL canoniques et les
 * hreflang de la preversion pointeraient vers la production.
 *
 * PREVIEW=1 marque toutes les pages en noindex. Indispensable : deux copies
 * indexables du meme contenu se feraient concurrence dans les resultats.
 */
export const siteUrl =
  process.env.SITE_URL?.replace(/\/$/, '') || 'https://dommoshipping.com';

export const isPreview = process.env.PREVIEW === '1';
