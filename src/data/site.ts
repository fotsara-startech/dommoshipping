/**
 * Constantes metier — reprises de lib/core/constants/app_constants.dart
 * Source de verite unique pour les coordonnees et mentions legales.
 */

export const site = {
  domain: 'https://dommoshipping.com',

  company: {
    name: 'Dommo Global Shipping Oy',
    shortName: 'Dommo Global Shipping',
    ytunnus: '3615520-7',
    ceo: 'Clotaire Aurelien Dommo Voufo',
    foundedISO: '2026-04-16',
    legalForm: 'Osakeyhtiö',
  },

  contact: {
    phone: '+358445244330',
    phoneDisplay: '+358 44 524 4330',
    email: 'contact@dommoshipping.com',
    whatsapp: 'https://wa.me/358445244330',
    street: 'Velhokuja 5',
    postalCode: '04230',
    city: 'Kerava',
    country: 'Finland',
    addressDisplay: 'Velhokuja 5, 04230 Kerava, Finland',
    lat: 60.4042,
    lng: 25.1042,
  },

  social: {
    // TODO client : lien Facebook officiel a fournir
    facebook: '',
  },
} as const;

export const mapsDirectionsUrl =
  'https://www.google.com/maps/search/?api=1&query=' +
  encodeURIComponent(site.contact.addressDisplay);
