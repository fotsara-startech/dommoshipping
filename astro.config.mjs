// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
import tailwindcss from '@tailwindcss/vite';

// Le meme code sert la production et la preversion de validation.
// Voir src/data/env.ts pour le detail.
const SITE = process.env.SITE_URL?.replace(/\/$/, '') || 'https://dommoshipping.com';
const IS_PREVIEW = process.env.PREVIEW === '1';

export default defineConfig({
  site: SITE,
  trailingSlash: 'always',
  build: { format: 'directory' },

  i18n: {
    locales: ['fr', 'en', 'fi'],
    defaultLocale: 'fr',
    routing: { prefixDefaultLocale: true },
  },

  // Pas de sitemap sur la preversion : elle est entierement en noindex,
  // un sitemap ne ferait qu'exposer ses URL inutilement.
  integrations: IS_PREVIEW
    ? []
    : [
        sitemap({
          i18n: {
            defaultLocale: 'fr',
            locales: { fr: 'fr-FI', en: 'en', fi: 'fi-FI' },
          },
          // Hors sitemap : les mentions legales (noindex) et la racine,
          // qui n'est qu'un aiguillage de langue vers /fr/, /en/ ou /fi/.
          filter: (page) =>
            !page.includes('/legal/') && page !== `${SITE}/`,
        }),
      ],

  vite: { plugins: [tailwindcss()] },
});
