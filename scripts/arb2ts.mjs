import { readFileSync, writeFileSync } from 'node:fs';

const locales = ['fr', 'en', 'fi'];
const data = {};
for (const l of locales) {
  const raw = JSON.parse(readFileSync(`lib/l10n/app_${l}.arb`, 'utf8'));
  data[l] = Object.fromEntries(
    Object.entries(raw).filter(([k]) => !k.startsWith('@'))
  );
}

const keys = Object.keys(data.fr);
const missing = [];
for (const l of locales) {
  for (const k of keys) if (!(k in data[l])) missing.push(`${l}.${k}`);
}

let out = '// GENERE depuis lib/l10n/*.arb par scripts/arb2ts.mjs — ne pas editer a la main.\n';
out += '// Les cles ajoutees par la refonte Nordic Cargo vivent dans src/i18n/ui.ts.\n\n';
out += 'export const base = {\n';
for (const l of locales) {
  out += '  ' + l + ': {\n';
  for (const k of keys) {
    out += '    ' + k + ': ' + JSON.stringify(data[l][k] ?? data.fr[k]) + ',\n';
  }
  out += '  },\n';
}
out += '} as const;\n';

writeFileSync('src/i18n/ui.base.ts', out, 'utf8');
console.log(
  'cles: ' + keys.length +
  ' | locales: ' + locales.join(',') +
  ' | manquantes: ' + (missing.length ? missing.join(', ') : 'aucune')
);
