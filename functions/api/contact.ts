/**
 * POST /api/contact — reception du formulaire de contact.
 *
 * Cloudflare Pages Function : vit a cote du site statique, sans serveur a gerer.
 * Le site Astro reste 100 % pre-rendu ; seule cette route est dynamique.
 *
 * Variables d'environnement a definir dans le projet Cloudflare Pages :
 *   RESEND_API_KEY  (obligatoire)  cle API Resend
 *   CONTACT_TO      (optionnel)    destinataire, defaut contact@dommoshipping.com
 *   CONTACT_FROM    (optionnel)    expediteur verifie chez Resend
 *
 * Anti-spam sans cookie ni service tiers : champ piege + delai minimal de
 * remplissage. Rien n'est stocke, rien n'est trace.
 */

interface Env {
  RESEND_API_KEY?: string;
  CONTACT_TO?: string;
  CONTACT_FROM?: string;
}

type Ctx = { request: Request; env: Env };

const SUBJECTS: Record<string, string> = {
  vehicle: 'Export de vehicule',
  container: 'Transport par conteneur',
  customs: 'Formalites douanieres',
  other: 'Autre demande',
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { 'content-type': 'application/json; charset=utf-8' },
  });

const clean = (v: unknown, max = 2000) =>
  typeof v === 'string' ? v.trim().slice(0, max) : '';

const escapeHtml = (s: string) =>
  s.replace(/[&<>"']/g, (c) =>
    c === '&'
      ? '&amp;'
      : c === '<'
        ? '&lt;'
        : c === '>'
          ? '&gt;'
          : c === '"'
            ? '&quot;'
            : '&#39;'
  );

export const onRequestPost = async ({ request, env }: Ctx): Promise<Response> => {
  let data: Record<string, unknown>;
  try {
    data = await request.json();
  } catch {
    return json({ error: 'invalid_json' }, 400);
  }

  // 1. Piege a robots : rempli = on repond 200 sans rien envoyer,
  //    pour ne pas renseigner le robot sur la detection.
  if (clean(data.company)) return json({ ok: true });

  // 2. Delai minimal : un humain met plus de 3 secondes a remplir.
  const startedAt = Number(data.startedAt);
  if (Number.isFinite(startedAt) && Date.now() - startedAt < 3000) {
    return json({ ok: true });
  }

  const name = clean(data.name, 120);
  const email = clean(data.email, 180);
  const phone = clean(data.phone, 60);
  const subject = clean(data.subject, 40);
  const message = clean(data.message, 5000);
  const consent = data.consent === 'on' || data.consent === true;
  const locale = clean(data.locale, 5) || 'fr';

  // 3. Validation serveur : ne jamais faire confiance au client.
  const errors: string[] = [];
  if (!name) errors.push('name');
  if (!email || !/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(email)) errors.push('email');
  if (!subject || !(subject in SUBJECTS)) errors.push('subject');
  if (message.length < 20) errors.push('message');
  if (!consent) errors.push('consent');

  if (errors.length) return json({ error: 'validation', fields: errors }, 400);

  if (!env.RESEND_API_KEY) {
    console.error('RESEND_API_KEY absente : le formulaire ne peut pas envoyer.');
    return json({ error: 'not_configured' }, 500);
  }

  const to = env.CONTACT_TO || 'contact@dommoshipping.com';
  const from = env.CONTACT_FROM || 'Site Dommo <site@dommoshipping.com>';
  const label = SUBJECTS[subject];

  const rows: [string, string][] = [
    ['Nom', name],
    ['Email', email],
    ['Telephone', phone || '—'],
    ['Besoin', label],
    ['Langue', locale],
  ];

  const html = `
    <div style="font-family:system-ui,sans-serif;font-size:15px;color:#0B1C33">
      <h2 style="margin:0 0 16px">Nouvelle demande — ${escapeHtml(label)}</h2>
      <table style="border-collapse:collapse;margin-bottom:20px">
        ${rows
          .map(
            ([k, v]) =>
              `<tr><td style="padding:4px 16px 4px 0;color:#6E7A8C">${k}</td>` +
              `<td style="padding:4px 0"><strong>${escapeHtml(v)}</strong></td></tr>`
          )
          .join('')}
      </table>
      <div style="border-left:2px solid #D35F28;padding-left:16px;white-space:pre-wrap">${escapeHtml(
        message
      )}</div>
    </div>`;

  const text =
    rows.map(([k, v]) => `${k}: ${v}`).join('\n') + `\n\n---\n${message}`;

  try {
    const res = await fetch('https://api.resend.com/emails', {
      method: 'POST',
      headers: {
        authorization: `Bearer ${env.RESEND_API_KEY}`,
        'content-type': 'application/json',
      },
      body: JSON.stringify({
        from,
        to: [to],
        reply_to: email,
        subject: `[Site] ${label} — ${name}`,
        html,
        text,
      }),
    });

    if (!res.ok) {
      console.error('Resend a repondu', res.status, await res.text());
      return json({ error: 'send_failed' }, 502);
    }
  } catch (e) {
    console.error('Appel Resend impossible', e);
    return json({ error: 'send_failed' }, 502);
  }

  return json({ ok: true });
};

// Cette route n'accepte que POST.
export const onRequestGet = async (): Promise<Response> =>
  new Response('Method Not Allowed', { status: 405, headers: { allow: 'POST' } });
