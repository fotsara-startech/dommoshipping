# Stack Astro — refonte Nordic Cargo

Remplace la vitrine Flutter Web par un site statique Astro.
Motif : Flutter Web peint le texte dans un `<canvas>`, donc le site ne contenait
aucun HTML indexable et imposait ~9,3 Mo de JS/WASM avant le premier contenu.

---

## Versions

| Paquet | Version |
|---|---|
| astro | 7.5.0 (Node >= 22.23.4) |
| tailwindcss / @tailwindcss/vite | 4.3.5 |
| @astrojs/sitemap | 3.7.7 |
| leaflet | 1.9.4 |

## Commandes

```
npm install
npm run dev       # serveur local
npm run build     # sortie statique dans dist/
npm run preview   # previsualise le build
npm run check     # verification des types Astro/TS
```

---

## Structure

```
src/
  styles/global.css        Tokens Nordic Cargo (@theme Tailwind v4)
  i18n/
    ui.base.ts             GENERE depuis lib/l10n/*.arb — ne pas editer
    ui.ts                  Fusion base + cles ajoutees par la refonte
    routing.ts             Slugs, chemins localises, navigation
  data/
    site.ts                Contacts, mentions legales, coordonnees
    destinations.ts        Ports desservis + ports de depart
  components/              Header, Footer, Seo, PortsMap, etc.
  layouts/BaseLayout.astro
  pages/
    index.astro            Racine : detection de langue -> /fr/ /en/ /fi/
    404.astro
    [lang]/                Les 6 pages, generees pour les 3 langues
scripts/arb2ts.mjs         Reconvertit les .arb Flutter en dictionnaire TS
```

## Internationalisation

- Routage natif Astro, `prefixDefaultLocale: true` : `/fr/services/`, `/en/services/`, `/fi/services/`
- 18 pages reelles (6 x 3), chacune avec `hreflang`, `canonical` et son propre contenu
- Les pages vivent dans `src/pages/[lang]/` avec `getStaticPaths()` : un seul fichier
  par page plutot que trois, le contenu venant des dictionnaires

### Modifier un texte

1. Cle existante issue de Flutter -> editer `lib/l10n/app_<lang>.arb`, puis `node scripts/arb2ts.mjs`
2. Cle ajoutee par la refonte -> editer directement l'objet `extra` dans `src/i18n/ui.ts`

Une cle absente d'une langue retombe sur le francais.

## SEO

- HTML pre-rendu, 0 Ko de JS sur toutes les pages sauf `/destinations/` (carte Leaflet differee)
- `sitemap-index.xml` genere au build, avec les alternances de langue
- `robots.txt` dans `public/`
- JSON-LD `LocalBusiness` sur la page d'accueil uniquement
- `/legal/` en `noindex` et exclue du sitemap

## Deploiement

GitHub Actions construit et pousse sur Cloudflare Pages (`.github/workflows/deploy.yml`).

- `main` -> production
- `redesign/**` -> URL de previsualisation dediee, pour faire valider sans toucher au site en ligne

Secrets requis : `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID` (inchanges).

---

## Resultat mesure

| | Flutter Web | Astro |
|---|---|---|
| Poids avant le premier contenu | ~9,3 Mo | ~62 Ko (HTML + CSS) |
| JS sur l'accueil | 2,5 Mo | 0 Ko (hors script de reveal, inline) |
| Dossier de build complet | 36 Mo | 675 Ko |
| Texte indexable sur l'accueil | 0 | 3 427 caracteres, 16 titres, 39 liens |
| Pages indexables | 1, vide | 15 (5 x 3 langues) |
| Duree du build | 3–5 min | 1,1 s |

`astro check` : 0 erreur, 0 avertissement sur 24 fichiers.
Leaflet (145 Ko) n'est charge que sur `/destinations/`, et seulement a l'approche de la carte.

## A faire avant la mise en production

- [ ] Repasser le workflow sur `npm ci` (le `package-lock.json` est desormais genere)
- [ ] Auto-heberger les fontes (`@fontsource`) au lieu de l'appel Google Fonts — RGPD
- [ ] Carte : les tuiles OpenStreetMap conviennent a un site vitrine. Si le trafic
      grimpe, prendre un fournisseur dedie (MapTiler, Carto) avec cle d'API
- [ ] Remplacer les photos Unsplash par des visuels de l'entreprise
- [ ] Logo officiel du client (le logotype actuel est un placeholder typographique)
- [ ] Photo du gerant sur `/about/` (initiales affichees en attendant)
- [ ] Lien Facebook (`site.social.facebook` est vide)
- [ ] Faire relire les textes EN et FI ajoutes par la refonte par un locuteur natif
- [ ] Confirmer avec le client la liste des ports et leur statut de desserte
- [ ] Mesurer Lighthouse sur l'URL de previsualisation


---

## Formulaire de contact

Le site reste 100 % statique. Seule la route `POST /api/contact` est dynamique :
c'est une **Cloudflare Pages Function** ([functions/api/contact.ts](../functions/api/contact.ts)),
deployee a cote des fichiers statiques. `wrangler pages deploy dist` embarque
automatiquement le dossier `functions/` present a la racine du depot — c'est le
cas de notre workflow. Attention : un depot par glisser-deposer depuis le
tableau de bord Cloudflare **ne compile pas** ce dossier.

### Variables d'environnement a definir

Dans Cloudflare Pages → le projet → *Settings* → *Environment variables*,
pour **Production** et **Preview** :

| Variable | Obligatoire | Role |
|---|---|---|
| `RESEND_API_KEY` | oui | Cle API [Resend](https://resend.com) |
| `CONTACT_TO` | non | Destinataire (defaut `contact@dommoshipping.com`) |
| `CONTACT_FROM` | non | Expediteur, doit etre un domaine verifie chez Resend |

Sans `RESEND_API_KEY`, la route repond `500 not_configured` et le formulaire
affiche son message d'erreur avec les coordonnees directes en secours. Le site
continue de fonctionner normalement.

Le domaine `dommoshipping.com` doit etre verifie chez Resend (enregistrements
SPF et DKIM) avant le premier envoi reel.

### Anti-spam

Sans cookie, sans captcha, sans service tiers — donc sans consentement a demander :

- **champ piege** (`company`), invisible et hors flux, jamais rempli par un humain ;
- **delai minimal** de 3 secondes entre l'affichage et l'envoi.

Dans les deux cas la route repond `200` sans rien envoyer, pour ne pas renseigner
le robot sur la detection.

### Tests

```
npm run test:contact
```

Couvre les huit cas de la route : piege, delai, email invalide, message trop
court, consentement absent, sujet inconnu, cle absente, envoi nominal.

---

## Reference naturelle — etat des lieux

En place et verifie sur le HTML produit :

- titre et meta description **uniques** sur chacune des 15 pages indexables ;
- `canonical`, trois `hreflang` et `x-default` par page ;
- donnees structurees : `LocalBusiness`, `WebSite`, `BreadcrumbList` (pages
  internes), `Service` + `OfferCatalog` (services), `ContactPage` +
  `ContactPoint` (contact) ;
- `og:image` 1200x630 ([public/og-default.jpg](../public/og-default.jpg)) et
  carte Twitter `summary_large_image` ;
- `sitemap-index.xml` (15 entrees, racine et mentions legales exclues),
  `robots.txt` pointant dessus ;
- un seul `<h1>` par page, images avec `alt` et dimensions, `preconnect` vers
  le domaine de l'image principale.

### A reprendre avant la mise en production

- **Image de partage** : la carte actuelle a ete composee en HTML puis capturee.
  Si le client fournit un logo vectoriel, la regenerer proprement.
- **Polices** : passer de Google Fonts a `@fontsource` (auto-hebergement, RGPD).
- **Tuiles de carte** : OpenStreetMap sans cle convient au trafic actuel ;
  prevoir MapTiler ou Carto avec cle si le trafic augmente.
- **Relecture native** des textes anglais et finnois ajoutes pour la refonte.
- **Lighthouse** a mesurer sur l'URL de deploiement, pas en developpement.


---

## Preversion de validation : nouveau.dommoshipping.com

La branche `redesign/astro` est deployee sur un sous-domaine dedie, pour
validation avant mise en production. Le site de production sur `main` n'est
jamais touche.

### Ce que fait le build

Deux variables pilotent la difference, lues dans
[src/data/env.ts](../src/data/env.ts) :

| Variable | Production (`main`) | Preversion (`redesign/**`) |
|---|---|---|
| `SITE_URL` | `https://dommoshipping.com` | `https://nouveau.dommoshipping.com` |
| `PREVIEW` | `0` | `1` |

Consequences sur la preversion :

- URL canoniques, `hreflang` et `og:image` pointent vers le sous-domaine, pas
  vers la production ;
- toutes les pages portent `noindex, nofollow` ;
- aucun sitemap n'est genere ;
- `robots.txt` **autorise** l'exploration. C'est volontaire : une balise
  `noindex` ne sert a rien si le robot n'a pas le droit de lire la page.
  Un `Disallow: /` produirait l'inverse de l'effet recherche — Google pourrait
  afficher l'URL sans jamais voir le `noindex`.

Le workflow verifie la sortie avant de deployer et echoue si la production
part en `noindex` ou si la preversion part en indexable.

### Mise en place du sous-domaine (une seule fois, dans Cloudflare)

Cloudflare Pages ne permet pas d'attacher directement un domaine a une
branche. La methode documentee passe par l'alias de branche :

1. Attendre qu'un deploiement de `redesign/astro` ait reussi.
2. Dans **Workers & Pages → dommoshipping → Custom domains**, ajouter
   `nouveau.dommoshipping.com` et l'activer. Cloudflare cree un enregistrement
   CNAME vers `dommoshipping.pages.dev`.
3. Dans **DNS**, modifier la cible de ce CNAME pour
   `redesign-astro.dommoshipping.pages.dev` (l'alias de la branche : les
   caracteres non alphanumeriques deviennent des tirets).
4. Verifier que l'enregistrement est **proxifie** (nuage orange). Sans cela,
   le sous-domaine retombe sur la branche de production.

Le domaine est deja sur les serveurs de noms Cloudflare
(`todd` / `harlee.ns.cloudflare.com`), la condition est donc remplie.

### Avant de presenter au client

Le formulaire affichera son message d'erreur tant que `RESEND_API_KEY` n'est
pas definie pour l'environnement **Preview** du projet Pages. Les coordonnees
directes restent proposees en secours.
