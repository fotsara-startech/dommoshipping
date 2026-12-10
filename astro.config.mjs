// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
  site: 'https://dommoshipping.com',
  trailingSlash: 'always',
  build: { format: 'directory' },

  i18n: {
    locales: ['fr', 'en', 'fi'],
    defaultLocale: 'fr',
    routing: { prefixDefaultLocale: true },
  },

  integrations: [
    sitemap({
      i18n: {
        defaultLocale: 'fr',
        locales: { fr: 'fr-FI', en: 'en', fi: 'fi-FI' },
      },
      // Hors sitemap : les mentions legales (noindex) et la racine,
      // qui n'est qu'un aiguillage de langue vers /fr/, /en/ ou /fi/.
      filter: (page) =>
        !page.includes('/legal/') && page !== 'https://dommoshipping.com/',
    }),
  ],

  vite: { plugins: [tailwindcss()] },
});
