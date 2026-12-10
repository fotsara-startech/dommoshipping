/**
 * Ports desservis — repris de lib/features/destinations/destinations_view.dart
 * Les noms de pays sont traduits par cle ; le nom du port reste tel quel.
 *
 * TODO client : confirmer la liste exacte et le statut de desserte.
 */

export type Destination = {
  id: string;
  port: string;
  /** Nom du pays par langue */
  country: { fr: string; en: string; fi: string };
  lat: number;
  lng: number;
  /** 'regular' = rotation etablie, 'request' = etudie au cas par cas */
  service: 'regular' | 'request';
};

export const destinations: Destination[] = [
  {
    id: 'douala',
    port: 'Douala',
    country: { fr: 'Cameroun', en: 'Cameroon', fi: 'Kamerun' },
    lat: 4.0511,
    lng: 9.7679,
    service: 'regular',
  },
  {
    id: 'abidjan',
    port: 'Abidjan',
    country: { fr: "Côte d'Ivoire", en: 'Ivory Coast', fi: 'Norsunluurannikko' },
    lat: 5.36,
    lng: -4.0083,
    service: 'regular',
  },
  {
    id: 'dakar',
    port: 'Dakar',
    country: { fr: 'Sénégal', en: 'Senegal', fi: 'Senegal' },
    lat: 14.6928,
    lng: -17.4467,
    service: 'regular',
  },
  {
    id: 'cotonou',
    port: 'Cotonou',
    country: { fr: 'Bénin', en: 'Benin', fi: 'Benin' },
    lat: 6.3654,
    lng: 2.4183,
    service: 'regular',
  },
  {
    id: 'lome',
    port: 'Lomé',
    country: { fr: 'Togo', en: 'Togo', fi: 'Togo' },
    lat: 6.1375,
    lng: 1.2123,
    service: 'regular',
  },
  {
    id: 'tema',
    port: 'Tema',
    country: { fr: 'Ghana', en: 'Ghana', fi: 'Ghana' },
    lat: 5.6037,
    lng: -0.187,
    service: 'regular',
  },
  {
    id: 'lagos',
    port: 'Lagos',
    country: { fr: 'Nigeria', en: 'Nigeria', fi: 'Nigeria' },
    lat: 6.4541,
    lng: 3.3947,
    service: 'regular',
  },
  {
    id: 'matadi',
    port: 'Matadi',
    country: { fr: 'RDC', en: 'DR Congo', fi: 'Kongon demokraattinen tasavalta' },
    lat: -5.8167,
    lng: 13.45,
    service: 'request',
  },
];

/** Points de depart cote Europe — TODO client : confirmer. */
export const originPorts = [
  { id: 'helsinki', port: 'Helsinki', lat: 60.1699, lng: 24.9384 },
  { id: 'antwerp', port: 'Antwerpen', lat: 51.2611, lng: 4.3861 },
  { id: 'rotterdam', port: 'Rotterdam', lat: 51.9244, lng: 4.4777 },
  { id: 'hamburg', port: 'Hamburg', lat: 53.5461, lng: 9.9661 },
];
