import { locales, type Locale, defaultLocale } from './ui.ts';
import type { UIKey } from './ui.ts';

/** Slugs partages par les trois langues — URLs stables et courtes. */
export const pageSlugs = {
  home: '',
  services: 'services',
  destinations: 'destinations',
  about: 'about',
  contact: 'contact',
  legal: 'legal',
} as const;

export type PageId = keyof typeof pageSlugs;

/** Chemin relatif localise, toujours avec slash final. */
export function path(locale: Locale, page: PageId): string {
  const slug = pageSlugs[page];
  return slug ? `/${locale}/${slug}/` : `/${locale}/`;
}

/** URL absolue, pour hreflang / canonical / JSON-LD. */
export function absolutePath(locale: Locale, page: PageId, site: string): string {
  return new URL(path(locale, page), site).href;
}

/** Les trois variantes d'une page, pour les balises hreflang. */
export function alternates(page: PageId, site: string) {
  return locales.map((l) => ({ locale: l, href: absolutePath(l, page, site) }));
}

/** Retrouve la langue et la page a partir d'un pathname. */
export function parsePathname(pathname: string): { locale: Locale; page: PageId } {
  const parts = pathname.split('/').filter(Boolean);
  const locale = (locales as readonly string[]).includes(parts[0])
    ? (parts[0] as Locale)
    : defaultLocale;
  const slug = parts[1] ?? '';
  const page =
    (Object.keys(pageSlugs) as PageId[]).find((k) => pageSlugs[k] === slug) ?? 'home';
  return { locale, page };
}

/** Navigation principale, dans l'ordre du cahier des charges. */
export const navigation: { page: PageId; labelKey: UIKey }[] = [
  { page: 'home', labelKey: 'navHome' },
  { page: 'services', labelKey: 'navServices' },
  { page: 'destinations', labelKey: 'navDestinations' },
  { page: 'about', labelKey: 'navAbout' },
  { page: 'contact', labelKey: 'navContact' },
];

/** Alimente getStaticPaths sur les routes [lang]/. */
export function localeParams() {
  return locales.map((lang) => ({ params: { lang }, props: { locale: lang } }));
}
