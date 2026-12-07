# Déploiement — Cloudflare Pages

Le site est une application **Flutter Web entièrement statique** (aucun backend,
aucune base de données). Elle est hébergée gratuitement sur **Cloudflare Pages**
(bande passante illimitée, CDN mondial, SSL gratuit).

Le build est fait par **GitHub Actions** et non par Cloudflare, car l'image de
build de Cloudflare Pages ne contient pas le SDK Flutter.

---

## ⚠️ Tant que ces étapes ne sont pas faites, le site n'existe pas

`https://dommoshipping.pages.dev` ne répondra **rien du tout** (domaine
inexistant) aussi longtemps que le projet Cloudflare n'a pas été créé et qu'un
premier déploiement n'a pas réussi. Ce n'est pas une panne : l'adresse est
celle que le site *aura*, pas celle qu'il a déjà.

Vérification en ligne de commande :

```
nslookup dommoshipping.pages.dev
```

« Non-existent domain » = le projet Cloudflare n'existe pas encore.

---

## 1. Créer le compte Cloudflare et récupérer deux identifiants

1. Créer un compte sur <https://dash.cloudflare.com> (gratuit).
2. **Account ID** : Dashboard → **Workers & Pages** → colonne de droite,
   « Account ID ». Le copier.
3. **API Token** : **My Profile** → **API Tokens** → **Create Token** → modèle
   **« Edit Cloudflare Workers »** (ou token personnalisé avec la permission
   `Account › Cloudflare Pages › Edit`). Le copier.
   ⚠️ Le token ne s'affiche qu'une seule fois.

Il n'y a **pas** de projet Pages à créer à la main : le workflow le crée tout
seul au premier déploiement (étape *Ensure Pages project exists*).

## 2. Enregistrer les secrets dans GitHub

Dépôt GitHub → **Settings** → **Secrets and variables** → **Actions** →
**New repository secret** :

| Nom du secret | Valeur |
|---|---|
| `CLOUDFLARE_API_TOKEN` | le token de l'étape 1 |
| `CLOUDFLARE_ACCOUNT_ID` | l'Account ID de l'étape 1 |

Ces deux valeurs ne doivent **jamais** être écrites dans un fichier du dépôt.

## 3. Pousser le code

Le workflow doit exister **sur GitHub** pour s'exécuter : tant que
`.github/workflows/deploy.yml` n'est que sur le poste local, rien ne se passe.

```
git add .github web/_headers DEPLOY.md .claude
git commit -m "Deploiement Cloudflare Pages"
git push
```

## 4. Suivre le déploiement

Onglet **Actions** du dépôt → le workflow *Deploy to Cloudflare Pages* démarre
au push. Déclenchement manuel possible via **Run workflow**.
Durée : environ 3 à 5 minutes (compilation Flutter comprise).

Une fois la coche verte affichée, le site est en ligne sur
`https://dommoshipping.pages.dev`.

En cas d'échec, ouvrir le run et lire l'étape en rouge :

| Message | Cause |
|---|---|
| `Unable to authenticate request` | `CLOUDFLARE_API_TOKEN` absent ou mal copié |
| `Could not route to /accounts//pages` | `CLOUDFLARE_ACCOUNT_ID` absent |
| `Project not found` | l'étape *Ensure Pages project exists* a échoué : vérifier que le token a bien la permission Pages › Edit |

## 5. Brancher le domaine dommoshipping.com

Le domaine reste chez **Namecheap** — seul l'hébergement a expiré, il n'y a
aucun transfert à faire.

**Option A — déléguer le DNS à Cloudflare (recommandé)**
1. Cloudflare → **Add a site** → `dommoshipping.com` → plan **Free**.
2. Cloudflare affiche deux nameservers (ex. `xxx.ns.cloudflare.com`).
3. Namecheap → **Domain List** → **Manage** → *Nameservers* → **Custom DNS** →
   coller les deux nameservers.
4. Cloudflare → projet Pages → **Custom domains** → **Set up a domain** →
   `dommoshipping.com`, puis répéter pour `www.dommoshipping.com`.
5. Propagation : de quelques minutes à 24 h. SSL automatique.

**Option B — garder le DNS chez Namecheap**
Dans *Advanced DNS* de Namecheap, créer un enregistrement
`CNAME` → `dommoshipping.pages.dev`. Fonctionne pour `www`, mais pas pour le
domaine racine chez tous les registrars (limitation CNAME à l'apex).
L'option A est plus fiable.

---

## ⚠️ L'adresse e-mail n'est PAS couverte par cet hébergement

`contact@dommoshipping.com` (défini dans
[`lib/core/constants/app_constants.dart`](lib/core/constants/app_constants.dart))
dépendait probablement de l'hébergement cPanel Namecheap expiré. Cloudflare
Pages n'héberge **pas** d'e-mail. Solutions :

- **Cloudflare Email Routing** — gratuit, redirige `contact@dommoshipping.com`
  vers une boîte Gmail existante (réception seulement). Disponible après
  l'option A ci-dessus.
- **Zoho Mail** — gratuit, 1 boîte, 5 Go, envoi + réception.
- **Google Workspace** — environ 6 €/mois, boîte complète.

---

## Notes techniques

- **Pas de fichier `_redirects`** : Cloudflare Pages retombe automatiquement sur
  `index.html` quand aucun fichier statique ne correspond. L'application utilise
  en plus le routage par hash (`/#/services`), donc tout passe par `index.html`.
- **[`web/_headers`](web/_headers)** règle le cache : revalidation systématique
  des fichiers d'entrée (`index.html`, `main.dart.js`, service worker) pour que
  les visiteurs voient immédiatement une nouvelle version, et cache long sur
  `canvaskit/`, `assets/` et `icons/`.
- **`--no-web-resources-cdn`** dans le workflow : sans ce drapeau, Flutter
  télécharge le moteur CanvasKit (~7 Mo) depuis `gstatic.com` à chaque visite.
  Avec le drapeau, il est servi depuis `dommoshipping.com` via le CDN
  Cloudflare — plus rapide pour les visiteurs africains, aucune dépendance à un
  tiers, et conforme au RGPD. Vérifié en local : le site s'affiche sans aucun
  appel à gstatic pour le moteur.
- **Version de Flutter** épinglée à `3.41.6` dans le workflow. En cas de montée
  de version en local, mettre à jour `flutter-version` pour que le build CI
  corresponde.
- Le dossier `build/` est ignoré par git : les artefacts ne sont jamais commités.
- **Prévisualiser le build en local** : `flutter build web --release
  --no-web-resources-cdn`, puis lancer la configuration `web-release`
  (`.claude/launch.json`) ou
  `python -m http.server 8787 --directory build/web`.

## Dépendances externes restantes (à traiter plus tard)

Deux ressources sont encore chargées depuis des serveurs tiers à chaque visite :

| Ressource | Origine | Risque |
|---|---|---|
| Polices | `fonts.gstatic.com` (package `google_fonts`) | RGPD : transmission de l'IP des visiteurs à Google sans consentement. Solution : embarquer les polices dans `assets/fonts/`. |
| Images d'arrière-plan | `images.unsplash.com` (`app_constants.dart`) | Lien direct vers Unsplash : l'image peut disparaître ou être lente. Solution : télécharger dans `assets/images/`. |

Aucun des deux ne bloque la mise en ligne.
