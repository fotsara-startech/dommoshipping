import { onRequestPost } from '../functions/api/contact.ts';

const post = (body: any, env: any = {}) =>
  onRequestPost({ request: new Request('https://x/api/contact', {
    method: 'POST', body: JSON.stringify(body),
  }), env } as any);

const base = {
  name: 'Jean Dupont', email: 'jean@example.com', subject: 'vehicle',
  message: 'Je souhaite expedier une Toyota vers Douala en fevrier prochain.',
  consent: 'on', locale: 'fr', startedAt: Date.now() - 30000,
};

let calls = 0;
const okFetch = async () => { calls++; return new Response('{"id":"1"}', { status: 200 }); };

const cases: [string, Promise<Response>, number][] = [
  ['piege a robots rempli',       post({ ...base, company: 'spam' }), 200],
  ['envoi trop rapide (<3s)',     post({ ...base, startedAt: Date.now() }), 200],
  ['email invalide',              post({ ...base, email: 'pasunemail' }), 400],
  ['message trop court',          post({ ...base, message: 'court' }), 400],
  ['consentement absent',         post({ ...base, consent: undefined }), 400],
  ['sujet inconnu',               post({ ...base, subject: 'piratage' }), 400],
  ['cle API absente',             post(base), 500],
];

let ko = 0;
for (const [label, p, attendu] of cases) {
  const r = await p;
  const bon = r.status === attendu;
  if (!bon) ko++;
  console.log(`${bon ? 'OK  ' : 'ECHEC'} ${label.padEnd(28)} ${r.status} (attendu ${attendu})`);
}

// Cas nominal : cle presente, Resend simule
globalThis.fetch = okFetch as any;
const r = await post(base, { RESEND_API_KEY: 'fake', CONTACT_TO: 'a@b.c' });
const bon = r.status === 200 && calls === 1;
if (!bon) ko++;
console.log(`${bon ? 'OK  ' : 'ECHEC'} ${'envoi nominal'.padEnd(28)} ${r.status}, appels Resend: ${calls}`);

console.log(ko ? `\n${ko} echec(s)` : '\nTous les cas passent');
process.exit(ko ? 1 : 0);
