# 📋 Spécifications du Site Web — Dommo Global Shipping Oy

> Document de référence pour la conception et le développement du site web.  
> Version : 1.1 | Date : Avril 2026 | Rédigé pour : Kiro Editor

---

## 1. INFORMATIONS GÉNÉRALES SUR LE PROJET

### 1.1 Présentation du client

| Champ | Valeur |
|---|---|
| **Raison sociale** | Dommo Global Shipping Oy |
| **Y-tunnus (SIREN finlandais)** | 3615520-7 |
| **Forme juridique** | Osakeyhtiö (Société par actions) |
| **Date de création** | 16 avril 2026 |
| **Siège social** | Velhokuja 5, 04230 Kerava, Finlande |
| **Secteur d'activité** | Freight forwarding — Export Europe → Afrique |
| **Gérant (CEO)** | Clotaire Aurelien Dommo Voufo |

### 1.2 Mission de l'entreprise

Dommo Global Shipping est un transitaire basé en Finlande, spécialisé dans l'export de véhicules et le transport par conteneurs entre l'Europe et l'Afrique. L'entreprise sert en priorité la diaspora africaine, les concessionnaires automobiles et les petites entreprises importatrices.

### 1.3 Objectif du site web

Créer une vitrine professionnelle en ligne qui :
- Inspire confiance et crédibilité auprès des clients potentiels
- Présente clairement les services proposés
- Facilite la prise de contact
- Reflète le sérieux d'une entreprise enregistrée officiellement en Finlande
- Se positionne à la hauteur des concurrents européens établis (ex. Overseas Forwarding, Hamburg)

---

## 2. ARCHITECTURE DU SITE (SITEMAP)

```
dommoshipping.com/
│
├── / ...................... Page d'accueil (Home)
├── /services .............. Nos services
├── /about ................. À propos / Qui sommes-nous
├── /destinations .......... Destinations desservies
├── /contact ............... Contact & coordonnées
└── /mentions-legales ...... Mentions légales / Privacy Policy
```

### 2.1 Navigation principale

La barre de navigation doit contenir dans l'ordre :
1. **Home** (lien logo aussi)
2. **Services**
3. **Destinations**
4. **About**
5. **Contact**
6. Sélecteur de langue : 🇫🇷 FR | 🇬🇧 EN | 🇫🇮 FI

---

## 3. LANGUES ET INTERNATIONALISATION (i18n)

### 3.1 Langues supportées

| Code | Langue | Statut |
|---|---|---|
| `fr` | Français | Langue principale (rédigé en priorité) |
| `en` | Anglais | Traduction complète |
| `fi` | Finnois | Traduction complète |

### 3.2 Implémentation recommandée

- Utiliser des fichiers de traduction JSON ou YAML séparés par langue
- Structure de fichiers suggérée :
  ```
  /locales/
    fr.json
    en.json
    fi.json
  ```
- Le sélecteur de langue doit être visible dans le header (icônes drapeaux + code langue)
- La langue détectée automatiquement selon le navigateur de l'utilisateur (`Accept-Language`)
- URL avec préfixe de langue : `/fr/`, `/en/`, `/fi/` (ou sous-domaines optionnels)

---

## 4. SPÉCIFICATIONS VISUELLES & DESIGN

### 4.1 Direction artistique

**Style général :** Professionnel, sobre, inspirant confiance — secteur maritime/logistique.  
**Références visuelles :** Overseas Forwarding (overseas-forwarding.de) — structure claire, navigation simple, mise en avant des services.

### 4.2 Palette de couleurs

| Rôle | Couleur | Code HEX |
|---|---|---|
| Couleur primaire | Bleu marine (ancre, mer, fiabilité) | `#0A2D5E` |
| Couleur secondaire | Bleu clair / ciel | `#1A73C8` |
| Couleur accent | Orange / ambre (action, énergie Afrique) | `#F59E0B` |
| Fond principal | Blanc pur | `#FFFFFF` |
| Fond secondaire | Gris très clair | `#F4F6F9` |
| Texte principal | Gris très foncé | `#1C1C1E` |
| Texte secondaire | Gris moyen | `#6B7280` |
| Bordures | Gris clair | `#E5E7EB` |

### 4.3 Typographie

| Usage | Police | Poids | Taille indicative |
|---|---|---|---|
| Titres (H1, H2) | **Inter** ou **Poppins** | Bold (700) | 32–48px |
| Sous-titres (H3) | **Inter** ou **Poppins** | SemiBold (600) | 20–26px |
| Corps de texte | **Inter** ou **Open Sans** | Regular (400) | 16px |
| Labels / Boutons | **Inter** | Medium (500) | 14–16px |

> Charger les polices via Google Fonts. Préférer `Inter` pour sa lisibilité sur tous les appareils.

### 4.4 Iconographie

- Utiliser **Lucide Icons** ou **Heroicons** (style outline, cohérent avec le thème sobre)
- Icônes représentant : bateau, conteneur, voiture, globe, document, téléphone, email, localisation

### 4.5 Imagerie

- Photos haute qualité de : porte-conteneurs, bateaux cargo, véhicules en cours d'embarquement, ports africains et européens
- Sources recommandées (libres de droits) : Unsplash, Pexels — mots-clés : *cargo ship, container port, vehicle export, African port*
- Pas de banque d'images génériques : privilégier des visuels authentiques du secteur maritime

### 4.6 Logo

- Le client doit fournir son logo (format SVG ou PNG haute résolution)
- En attendant : utiliser le nom "**Dommo Global Shipping**" en typographie bold bleu marine avec une icône ancre ou globe
- Version dark (fond sombre) et light (fond blanc) à prévoir

---

## 5. SPÉCIFICATIONS PAR PAGE

---

### 5.1 Page d'accueil (`/`)

#### Hero Section
- **Image de fond plein écran :** cargo ship / port — overlay bleu marine semi-transparent
- **Accroche principale (H1) :**
  - FR : *"Votre pont logistique entre l'Europe et l'Afrique"*
  - EN : *"Your Logistics Bridge Between Europe and Africa"*
  - FI : *"Logistiikkasiltasi Euroopan ja Afrikan välillä"*
- **Sous-titre (H2) :** Présentation en 1–2 phrases de l'activité
- **CTA Principal :** Bouton "Nous contacter" → `/contact`
- **CTA Secondaire :** Bouton "Nos services" → `/services` (outline/ghost)

#### Section Chiffres clés (3 colonnes)
| Icône | Valeur | Label |
|---|---|---|
| 🚢 | Europe → Afrique | Spécialité |
| 📦 | LCL & FCL | Conteneurs |
| 🚗 | Véhicules & marchandises | Export |

#### Section Services (aperçu — 3 cards)
- Card 1 : Export de véhicules
- Card 2 : Transport par conteneurs
- Card 3 : Coordination logistique & assistance douanière
- Chaque card : icône + titre + courte description + lien "En savoir plus" → `/services`

#### Section Pourquoi nous choisir
- 4 arguments : Fiabilité | Expertise | Réseau Africa | Basé en Finlande (UE)
- Style : liste avec icônes check ou grille 2×2

#### Section À propos (teaser)
- Texte court présentant la vision de l'entreprise
- Photo ou illustration côté droit
- Bouton "En savoir plus" → `/about`

#### Section Appel à l'action (CTA bas de page)
- Fond bleu marine
- Texte : *"Prêt à expédier ? Contactez-nous dès aujourd'hui."*
- Bouton blanc/orange → `/contact`

---

### 5.2 Page Services (`/services`)

#### Header de page
- Image de fond : conteneurs empilés / navire
- Titre H1 : "Nos Services"

#### Services détaillés (3 sections)

**Service 1 — Export de Véhicules**
- Description : Export de voitures et véhicules d'occasion depuis l'Europe vers l'Afrique
- Détails : Gestion des documents d'exportation, coordination avec les terminaux portuaires, transport des véhicules jusqu'au port
- Tarification indicative : Commission de 300€ à 1 000€ par véhicule
- Icône : 🚗

**Service 2 — Transport par Conteneurs**
- Description : Expéditions FCL (conteneur complet) et LCL (groupage)
- Détails : Optimisation du remplissage, suivi du conteneur, documentation complète, dédouanement
- Tarification indicative : Marge de 10% à 30% sur le transport
- Icône : 📦

**Service 3 — Coordination Logistique & Assistance Douanière**
- Description : Accompagnement complet de A à Z pour les formalités
- Détails : Préparation des documents douaniers, coordination avec les partenaires africains, conseil aux importateurs
- Icône : 📋

#### Section Documents & Formalités (optionnelle, à développer)
- Aperçu des types de documents gérés : Bill of Lading, documents d'export, certificats

---

### 5.3 Page Destinations (`/destinations`)

#### Header de page
- Titre : "Nos destinations en Afrique"
- Sous-titre : "Nous couvrons les principaux marchés africains"

#### Carte interactive (recommandée)
- Carte de l'Afrique avec les pays/ports desservis mis en évidence
- Implémentation : Leaflet.js ou SVG map simple
- Couleur des pays desservis : bleu secondaire `#1A73C8`

#### Liste des destinations (à renseigner avec le client)
Exemples probables selon le marché cible (diaspora africaine en Finlande) :
- Cameroun (Port de Douala)
- Côte d'Ivoire (Port d'Abidjan)
- Sénégal (Port de Dakar)
- Bénin (Port de Cotonou)
- Togo (Port de Lomé)
- Ghana (Port de Tema)
- Nigeria (Port de Lagos)
- RDC (Port de Matadi)

> ⚠️ **À confirmer avec le client** : liste exacte des destinations desservies

---

### 5.4 Page À propos (`/about`)

#### Section Histoire / Mission
- Fondation de l'entreprise : avril 2026, Kerava, Finlande
- Mission : Relier l'Europe à l'Afrique par une logistique fiable et abordable
- Vision : Devenir le transitaire de référence pour la diaspora africaine en Europe du Nord

#### Section Équipe
| Nom | Rôle | Photo |
|---|---|---|
| Clotaire Aurelien Dommo Voufo | CEO & Fondateur | À fournir |

#### Section Légalité & Confiance
- Enregistré au registre du commerce finlandais (PRH) : **Y-tunnus 3615520-7**
- Enregistrement officiel depuis le 16 avril 2026
- Société de droit finlandais (UE)
- Afficher le badge "Société officielle finlandaise" ou le logo PRH

#### Section Valeurs
- Fiabilité
- Transparence
- Proximité avec la communauté africaine
- Professionnalisme

---

### 5.5 Page Contact (`/contact`)

#### Informations de contact (à renseigner avec le client)

| Type | Valeur |
|---|---|
| **Adresse postale** | Velhokuja 5, 04230 Kerava, Finlande |
| **Email** | contact@dommoshipping.com |
| **Téléphone** | +358 44 524 4330 |
| **WhatsApp Business** | +358 44 524 4330 |
| **Facebook** | *(à fournir — lien vers la page/groupe)* |

#### Éléments à afficher
- Icônes cliquables : téléphone, email, WhatsApp, Facebook
- Bouton WhatsApp avec lien direct `https://wa.me/358445244330`
- Carte Google Maps intégrée (localisation Kerava)
- Horaires d'ouverture (à confirmer avec le client)

#### Pas de formulaire de contact en ligne
*(choix validé — coordonnées directes uniquement)*

---

### 5.6 Page Mentions légales (`/mentions-legales`)

Contenu obligatoire (RGPD + droit finlandais) :
- Raison sociale : Dommo Global Shipping Oy
- Y-tunnus : 3615520-7
- Adresse : Velhokuja 5, 04230 Kerava, Finlande
- Responsable : Clotaire Aurelien Dommo Voufo
- Politique de cookies (si applicable)
- Politique de confidentialité / traitement des données personnelles

---

## 6. SPÉCIFICATIONS TECHNIQUES

### 6.1 Stack technologique — Flutter Web

| Composant | Choix retenu | Notes |
|---|---|---|
| **Framework** | **Flutter Web** (Dart) | Framework principal, cible web via compilation vers HTML/JS/WASM |
| **Langage** | Dart | Langage natif de Flutter |
| **i18n** | `flutter_localizations` + `intl` | Package officiel Flutter pour le multilingue |
| **Routing** | `go_router` | Navigation déclarative, gestion des routes `/fr/`, `/en/`, `/fi/` |
| **State management** | `provider` ou `riverpod` | Gestion de l'état (langue active, thème) |
| **HTTP / liens externes** | `url_launcher` | Ouvrir WhatsApp, email, téléphone depuis le web |
| **Cartes** | `flutter_map` + OpenStreetMap | Carte interactive sur la page Destinations et Contact |
| **Icônes** | `flutter_svg` + Material Icons | Icônes vectorielles cohérentes |
| **Fonts** | Google Fonts via `google_fonts` | Package Flutter pour charger Inter / Poppins |
| **Hébergement** | **Namecheap** (namecheap.com) | Hébergement web statique — build Flutter Web uploadé via FTP ou CI/CD |
| **Nom de domaine** | **dommoshipping.com** | Enregistré sur Namecheap |
| **SSL** | Inclus Namecheap ou Let's Encrypt | HTTPS obligatoire |
| **CMS (optionnel)** | Fichiers JSON statiques en V1 | Contenu éditable sans backend |

#### Commandes de build Flutter Web

```bash
# Activer le support web
flutter config --enable-web

# Build de production (output dans /build/web/)
flutter build web --release --web-renderer canvaskit

# Pour un meilleur SEO : renderer HTML (moins performant visuellement)
flutter build web --release --web-renderer html
```

> ⚠️ **Note importante SEO avec Flutter Web** : Flutter Web compile vers du JavaScript/Canvas, ce qui peut limiter l'indexation par les moteurs de recherche. Pour maximiser le SEO, privilégier le renderer `html` plutôt que `canvaskit`, et ajouter des balises `<meta>` manuellement dans le fichier `web/index.html`.

#### Structure du projet Flutter recommandée

```
lib/
├── main.dart
├── app.dart                  # Configuration routes + thème
├── l10n/                     # Fichiers de traduction
│   ├── app_fr.arb
│   ├── app_en.arb
│   └── app_fi.arb
├── core/
│   ├── theme/                # Couleurs, typographie, thème global
│   └── constants/            # URLs, coordonnées, constantes
├── features/
│   ├── home/                 # Page d'accueil
│   ├── services/             # Page Services
│   ├── destinations/         # Page Destinations
│   ├── about/                # Page À propos
│   └── contact/              # Page Contact
└── shared/
    ├── widgets/              # Header, Footer, Boutons, Cards réutilisables
    └── layout/               # Mise en page responsive
```

> Si le client préfère une solution plus simple sans Flutter : **HTML/CSS/JS vanilla** avec un fichier de traduction JSON reste une alternative légère.

### 6.2 Responsive Design — Exigence 100%

**Le site doit être intégralement responsive sur tous les types d'écrans.** Aucune page, section ou composant ne doit être cassé ou illisible quel que soit l'appareil.

#### Breakpoints Flutter Web à respecter

| Nom | Largeur min | Cible |
|---|---|---|
| Mobile | 320px | Smartphones (portrait) |
| Mobile large | 480px | Smartphones (paysage) |
| Tablet | 768px | Tablettes portrait |
| Tablet large | 1024px | Tablettes paysage / petits laptops |
| Desktop | 1280px | Ordinateurs de bureau |
| Desktop large | 1440px+ | Grands écrans |

#### Implémentation Flutter recommandée

```dart
// Utiliser LayoutBuilder ou MediaQuery pour adapter les layouts
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth < 768) {
      return MobileLayout();       // Colonne unique, hamburger menu
    } else if (constraints.maxWidth < 1024) {
      return TabletLayout();       // 2 colonnes
    } else {
      return DesktopLayout();      // 3+ colonnes, navbar horizontale
    }
  },
)
```

#### Règles responsive obligatoires

- **Mobile First** : concevoir d'abord pour mobile (≥320px), élargir ensuite
- Navigation mobile : menu hamburger → `Drawer` Flutter latéral
- Images : utiliser `flutter_cached_network_image` avec gestion du ratio
- Textes : tailles de police adaptatives (`TextScaler` ou calcul selon largeur)
- Grilles : passer de 1 colonne (mobile) → 2 (tablette) → 3 (desktop)
- Boutons et zones tactiles : minimum 48×48px (recommandation Material Design)
- Hero section : hauteur adaptative, jamais de texte coupé
- Footer : empilé verticalement sur mobile, 3 colonnes sur desktop
- Aucun scroll horizontal autorisé sur aucun breakpoint

### 6.3 Performance

- Score Lighthouse cible : ≥ 90 (Performance, Accessibilité, SEO)
- Build Flutter Web en mode `--release` obligatoire (jamais de build debug en production)
- Renderer `html` recommandé pour le SEO (plutôt que `canvaskit`)
- Images : compressées en WebP, chargement lazy via `flutter_cached_network_image`
- Fonts : chargées via `google_fonts` avec mise en cache locale
- Lazy loading des pages (routes chargées à la demande avec `go_router`)

### 6.4 SEO

- Balises `<meta>` title, description et `hreflang` à renseigner manuellement dans `web/index.html`
- Sitemap XML à générer et uploader manuellement sur Namecheap (`/sitemap.xml`)
- Fichier `robots.txt` à placer dans le dossier `web/`
- Données structurées Schema.org type `LocalBusiness` dans le `<head>`
- URLs propres via `go_router` : `/fr/services`, `/en/services`, `/fi/services`
- Le renderer `html` de Flutter est préféré au `canvaskit` pour la lisibilité par les crawlers

**Mots-clés cibles :**
- "freight forwarding Finland Africa"
- "export voiture Europe Afrique"
- "container shipping Finland"
- "transitaire finlandais Afrique"
- "vehicle export diaspora africaine"
- "dommoshipping.com"

### 6.5 Accessibilité

- Standard visé : WCAG 2.1 niveau AA
- Contraste texte/fond conforme (ratio ≥ 4.5:1 pour le texte normal)
- `Semantics` widget Flutter sur les éléments interactifs importants
- Tailles de zones tactiles ≥ 48×48px
- Navigation au clavier possible (Flutter Web supporte les interactions clavier)
- Textes alternatifs sur toutes les images (`semanticLabel`)

### 6.6 Sécurité

- HTTPS obligatoire (certificat SSL via Namecheap ou Let's Encrypt)
- Pas de formulaire → risque CSRF limité
- Headers de sécurité à configurer dans le `.htaccess` sur l'hébergement Namecheap : `X-Frame-Options`, `Content-Security-Policy`

---

## 7. COMPOSANTS UI RÉCURRENTS

### 7.1 Header / Navigation

```
[LOGO]                    [Home] [Services] [Destinations] [About] [Contact]    [FR | EN | FI]
```

- Sticky (reste en haut au scroll)
- Fond blanc avec ombre légère au scroll
- Logo à gauche, navigation centrée ou à droite
- Sélecteur langue tout à droite
- Sur mobile : hamburger menu → drawer latéral

### 7.2 Footer

```
[LOGO + tagline]          [Liens rapides]          [Contact rapide]

Dommo Global Shipping Oy | Y-tunnus: 3615520-7 | Kerava, Finlande
© 2026 Dommo Global Shipping Oy — Tous droits réservés | Mentions légales
```

Colonnes du footer :
1. Logo + courte description + réseaux sociaux (Facebook, WhatsApp)
2. Liens rapides : Home, Services, Destinations, About, Contact
3. Coordonnées : adresse, téléphone, email

### 7.3 Boutons

| Type | Style | Usage |
|---|---|---|
| Primary | Fond bleu marine `#0A2D5E`, texte blanc | Action principale |
| Secondary | Outline bleu, texte bleu | Action secondaire |
| Accent | Fond orange `#F59E0B`, texte blanc | CTA urgent / fort |
| Ghost | Fond transparent, texte blanc | Sur fonds sombres |

### 7.4 Cards de service

```
┌─────────────────────────┐
│  [Icône]                │
│  Titre du service       │
│  Description courte...  │
│  [En savoir plus →]     │
└─────────────────────────┘
```

- Border-radius : 12px
- Ombre légère (`box-shadow`)
- Hover : légère élévation de l'ombre + légère translation vers le haut

---

## 8. CONTENU TEXTUEL (ÉBAUCHE)

### 8.1 Tagline

- FR : *"Votre pont logistique entre l'Europe et l'Afrique"*
- EN : *"Your Logistics Bridge Between Europe and Africa"*
- FI : *"Logistiikkasiltasi Euroopan ja Afrikan välillä"*

### 8.2 Description courte (méta-description / intro)

- FR : *"Dommo Global Shipping, société finlandaise basée à Kerava, spécialisée dans l'export de véhicules et le transport de conteneurs entre l'Europe et l'Afrique. Fiabilité, proximité, expertise."*
- EN : *"Dommo Global Shipping, Finland-based freight forwarder specializing in vehicle export and container transport from Europe to Africa. Reliable, expert, and close to our customers."*
- FI : *"Dommo Global Shipping on keravalainen huolintayritys, joka on erikoistunut ajoneuvojen vientiin ja konttikuljetuksiin Euroopasta Afrikkaan."*

---

## 9. INTÉGRATIONS & FONCTIONNALITÉS SPÉCIALES

| Fonctionnalité | Détail | Priorité |
|---|---|---|
| **Bouton WhatsApp flottant** | Icône WhatsApp en bas à droite, ouvre un chat direct | HAUTE |
| **Lien Facebook** | Lien vers la page/groupe Facebook de l'entreprise | HAUTE |
| **Google Maps embed** | Carte sur la page contact (Kerava) | MOYENNE |
| **Carte Afrique interactive** | Pays/ports desservis sur `/destinations` | MOYENNE |
| **Tracking de colis** | Non prévu en V1 | FUTURE |
| **Espace client / login** | Non prévu en V1 | FUTURE |
| **Blog / Actualités** | Non prévu en V1 | FUTURE |

---

## 10. LIVRABLES ATTENDUS

| Livrable | Description |
|---|---|
| Maquettes (Wireframes) | Maquettes basse fidélité des pages principales |
| Maquettes HD | Design haute fidélité (Figma recommandé) |
| Code source | Repository Git (GitHub / GitLab) |
| Site en ligne | URL de staging puis production |
| Documentation | Guide de mise à jour du contenu |

---

## 11. INFORMATIONS MANQUANTES (À RECUEILLIR AUPRÈS DU CLIENT)

> Ces éléments doivent être fournis par le client avant de finaliser le développement.

- [x] Email professionnel de contact → `contact@dommoshipping.com`
- [x] Numéro de téléphone → `+358 44 524 4330`
- [x] Numéro WhatsApp Business → `+358 44 524 4330`
- [x] Nom de domaine → `dommoshipping.com` (Namecheap)
- [x] Hébergeur → Namecheap.com
- [ ] Lien page Facebook / groupe
- [ ] Logo officiel (SVG ou PNG haute résolution)
- [ ] Photo du gérant (pour la page About)
- [ ] Liste exacte des destinations desservies en Afrique
- [ ] Photos spécifiques à l'entreprise (si disponibles)

---

## 12. PLANNING INDICATIF

| Phase | Tâche | Durée estimée |
|---|---|---|
| Phase 1 | Recueil des informations manquantes + validation des specs | 1 semaine |
| Phase 2 | Maquettes wireframes (toutes pages) | 1 semaine |
| Phase 3 | Design haute fidélité (Figma) | 1–2 semaines |
| Phase 4 | Setup projet Flutter Web + thème + routing + i18n | 1 semaine |
| Phase 5 | Développement des pages (Flutter Web) | 2–3 semaines |
| Phase 6 | Intégration responsive (mobile / tablette / desktop) | 1 semaine |
| Phase 7 | Tests & recettage (multi-navigateurs, multi-écrans) | 3–5 jours |
| Phase 8 | Déploiement sur Namecheap (dommoshipping.com) + SSL | 2–3 jours |
| **TOTAL** | | **~8 à 11 semaines** |

---

*Document rédigé en avril 2026 — À mettre à jour en cas de changement de périmètre.*
