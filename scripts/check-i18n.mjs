/**
 * Verifie, sans lancer Astro, que chaque cle t('...') utilisee dans les pages
 * et composants existe bien dans le dictionnaire, et que chaque page citee
 * dans path()/absolutePath() est un identifiant connu.
 *
 *   node scripts/check-i18n.mjs
 */
import { readdirSync, readFileSync, statSync } from 'node:fs';
import { join } from 'node:path';

const { ui, locales } = await import('../src/i18n/ui.ts');
const { pageSlugs } = await import('../src/i18n/routing.ts');

function walk(dir) {
  const out = [];
  for (const entry of readdirSync(dir)) {
    const full = join(dir, entry);
    if (statSync(full).isDirectory()) out.push(...walk(full));
    else if (/\.(astro|ts)$/.test(entry)) out.push(full);
  }
  return out;
}

const files = walk('src');
const knownKeys = new Set(Object.keys(ui.fr));
const knownPages = new Set(Object.keys(pageSlugs));

let problems = 0;

for (const file of files) {
  const src = readFileSync(file, 'utf8');

  for (const m of src.matchAll(/\bt\(\s*'([^']+)'\s*\)/g)) {
    if (!knownKeys.has(m[1])) {
      console.log(`  cle inconnue   ${m[1]}  (${file})`);
      problems++;
    }
  }

  for (const m of src.matchAll(/\b(?:path|absolutePath)\(\s*\w+\s*,\s*'([^']+)'/g)) {
    if (!knownPages.has(m[1])) {
      console.log(`  page inconnue  ${m[1]}  (${file})`);
      problems++;
    }
  }
}

// Parite entre les trois langues
for (const l of locales) {
  for (const k of knownKeys) {
    if (!(k in ui[l])) {
      console.log(`  traduction manquante  ${l}.${k}`);
      problems++;
    }
  }
}

console.log(
  problems === 0
    ? `OK — ${knownKeys.size} cles x ${locales.length} langues, ${files.length} fichiers verifies`
    : `${problems} probleme(s)`
);

process.exit(problems === 0 ? 0 : 1);
