import { base } from './ui.base.ts';

export const locales = ['fr', 'en', 'fi'] as const;
export type Locale = (typeof locales)[number];
export const defaultLocale: Locale = 'fr';

/** Libelles natifs du selecteur de langue */
export const localeNames: Record<Locale, string> = {
  fr: 'Français',
  en: 'English',
  fi: 'Suomi',
};

/** Code BCP-47 complet, pour <html lang> et hreflang */
export const localeTags: Record<Locale, string> = {
  fr: 'fr-FR',
  en: 'en',
  fi: 'fi-FI',
};

/**
 * Cles ajoutees par la refonte Nordic Cargo.
 * Les cles historiques viennent de ui.base.ts (genere depuis les .arb Flutter).
 */
const extra = {
  fr: {
    skipToContent: 'Aller au contenu',
    langLabel: 'Langue',
    navQuote: 'Demander un devis',
    menuOpen: 'Ouvrir le menu',
    menuClose: 'Fermer le menu',

    heroEyebrow: 'Transitaire finlandais · Y-tunnus 3615520-7',
    heroHighlight: 'pont logistique',
    heroScroll: 'Découvrir',

    corridorLabel: 'Le corridor',
    corridorTitle: 'Un couloir maritime, deux continents',
    corridorText:
      "Nous consolidons vos véhicules et vos marchandises au départ de la Finlande et des grands ports d'Europe du Nord, puis nous les acheminons vers les principaux ports d'Afrique de l'Ouest et Centrale.",
    corridorFrom: 'Départ Europe',
    corridorTo: 'Arrivée Afrique',
    corridorFromValue: 'Finlande, Belgique, Pays-Bas, Allemagne',
    corridorToValue: "Afrique de l'Ouest & Centrale",

    processLabel: 'Comment ça marche',
    processTitle: 'Quatre étapes, zéro angle mort',
    processSubtitle:
      'Un interlocuteur unique du premier appel jusqu’à la remise au port de destination.',
    process1Title: 'Votre demande',
    process1Desc:
      'Vous nous décrivez le véhicule ou la marchandise, le port visé et vos délais. Nous revenons avec un devis clair.',
    process2Title: 'Prise en charge',
    process2Desc:
      "Nous organisons l'acheminement jusqu'au terminal et préparons l'ensemble des documents d'export.",
    process3Title: 'Expédition',
    process3Desc:
      'Chargement, connaissement, départ. Vous recevez les références de suivi et les documents originaux.',
    process4Title: 'Arrivée & dédouanement',
    process4Desc:
      'Nos partenaires locaux prennent le relais au port de destination pour un dédouanement fluide.',

    trustLabel: 'Cadre légal',
    trustTitle: 'Une société finlandaise, pas un intermédiaire',
    trustText:
      "Dommo Global Shipping Oy est enregistrée au registre du commerce finlandais (PRH) et opère dans le cadre juridique de l'Union Européenne.",

    destPort: 'Port',
    destCountry: 'Pays',
    destStatus: 'Desserte',
    destActive: 'Régulière',
    destOnRequest: 'Sur demande',
    destMapTitle: 'Ports desservis',
    destDisclaimer:
      'Cette liste évolue selon les rotations disponibles. Contactez-nous pour confirmer la desserte de votre port.',

    contactDirectLabel: 'Parlons-en',
    contactHoursTitle: 'Horaires',
    contactHoursValue: 'Lundi – Vendredi, 9h00 – 17h00 (EET)',
    contactDirectNote:
      'Pour une réponse immédiate, écrivez-nous directement. Le formulaire plus bas convient mieux aux demandes de devis détaillées.',
    contactCallAction: 'Appeler',
    contactMailAction: 'Envoyer un email',

    ctaFinalLabel: 'Prochaine étape',
    backHome: "Retour à l'accueil",
    notFoundTitle: 'Page introuvable',
    notFoundText: "Cette page n'existe pas ou a été déplacée.",

    formLabel: 'Formulaire',
    formTitle: 'Décrivez-nous votre expédition',
    formIntro:
      'Plus vous nous en dites, plus notre devis sera précis. Réponse sous un jour ouvré.',
    formName: 'Nom complet',
    formEmail: 'Email',
    formPhone: 'Téléphone',
    formSubject: 'Votre besoin',
    formMessage: 'Votre message',
    formMessageHint:
      'Type de véhicule ou de marchandise, port de destination, délai souhaité.',
    formOptional: 'facultatif',
    formChoose: 'Sélectionnez…',
    formSubjectVehicle: 'Export de véhicule',
    formSubjectContainer: 'Transport par conteneur',
    formSubjectCustoms: 'Formalités douanières',
    formSubjectOther: 'Autre demande',
    formConsent:
      "J'accepte que ces informations soient utilisées pour répondre à ma demande.",
    formSubmit: 'Envoyer la demande',
    formSending: 'Envoi en cours…',
    formSuccessTitle: 'Message envoyé',
    formSuccessText:
      'Merci. Nous revenons vers vous sous un jour ouvré. Pour une réponse immédiate, écrivez-nous sur WhatsApp.',
    formErrorTitle: "L'envoi a échoué",
    formErrorText:
      'Réessayez dans un instant, ou contactez-nous directement par email ou WhatsApp.',
    formErrRequired: 'Ce champ est obligatoire.',
    formErrEmail: 'Entrez une adresse email valide.',
    formErrMessage: 'Donnez-nous un peu plus de détail (20 caractères minimum).',
    formErrConsent: 'Merci de cocher cette case pour continuer.',
    formNoJs:
      "Ce formulaire nécessite JavaScript. Vous pouvez aussi nous écrire directement à l'adresse ci-dessus.",
    metaDescServices:
      "Export de véhicules, transport par conteneur et formalités douanières entre la Finlande et l'Afrique de l'Ouest. Devis sous un jour ouvré.",
    metaDescDestinations:
      'Douala, Abidjan, Dakar, Cotonou, Lomé, Tema, Lagos, Matadi : les ports que nous desservons depuis Helsinki, Anvers, Rotterdam et Hambourg.',
    metaDescAbout:
      "Dommo Global Shipping Oy, société finlandaise basée à Helsinki, organise le transport maritime de véhicules et de marchandises vers l'Afrique.",
    metaDescContact:
      "Contactez Dommo Global Shipping à Helsinki : devis gratuit pour votre expédition vers l'Afrique de l'Ouest. Réponse sous un jour ouvré.",
  },

  en: {
    skipToContent: 'Skip to content',
    langLabel: 'Language',
    navQuote: 'Request a quote',
    menuOpen: 'Open menu',
    menuClose: 'Close menu',

    heroEyebrow: 'Finnish freight forwarder · Y-tunnus 3615520-7',
    heroHighlight: 'Logistics Bridge',
    heroScroll: 'Explore',

    corridorLabel: 'The corridor',
    corridorTitle: 'One sea lane, two continents',
    corridorText:
      'We consolidate your vehicles and cargo in Finland and the major ports of Northern Europe, then move them to the main ports of West and Central Africa.',
    corridorFrom: 'Departure Europe',
    corridorTo: 'Arrival Africa',
    corridorFromValue: 'Finland, Belgium, Netherlands, Germany',
    corridorToValue: 'West & Central Africa',

    processLabel: 'How it works',
    processTitle: 'Four steps, no blind spots',
    processSubtitle:
      'A single point of contact from the first call to handover at the destination port.',
    process1Title: 'Your request',
    process1Desc:
      'Tell us the vehicle or cargo, the target port and your timeline. We come back with a clear quote.',
    process2Title: 'Collection',
    process2Desc:
      'We arrange transport to the terminal and prepare the full set of export documents.',
    process3Title: 'Shipping',
    process3Desc:
      'Loading, bill of lading, departure. You receive tracking references and the original documents.',
    process4Title: 'Arrival & clearance',
    process4Desc:
      'Our local partners take over at the destination port for smooth customs clearance.',

    trustLabel: 'Legal standing',
    trustTitle: 'A Finnish company, not a middleman',
    trustText:
      'Dommo Global Shipping Oy is registered with the Finnish Trade Register (PRH) and operates under European Union law.',

    destPort: 'Port',
    destCountry: 'Country',
    destStatus: 'Service',
    destActive: 'Regular',
    destOnRequest: 'On request',
    destMapTitle: 'Ports served',
    destDisclaimer:
      'This list changes with available rotations. Contact us to confirm service to your port.',

    contactDirectLabel: "Let's talk",
    contactHoursTitle: 'Opening hours',
    contactHoursValue: 'Monday – Friday, 9:00 – 17:00 (EET)',
    contactDirectNote:
      'For an immediate answer, write to us directly. The form below is better suited to detailed quote requests.',
    contactCallAction: 'Call us',
    contactMailAction: 'Send an email',

    ctaFinalLabel: 'Next step',
    backHome: 'Back to home',
    notFoundTitle: 'Page not found',
    notFoundText: 'This page does not exist or has been moved.',

    formLabel: 'Enquiry form',
    formTitle: 'Tell us about your shipment',
    formIntro:
      'The more detail you give, the sharper our quote. We reply within one business day.',
    formName: 'Full name',
    formEmail: 'Email',
    formPhone: 'Phone',
    formSubject: 'What do you need?',
    formMessage: 'Your message',
    formMessageHint:
      'Type of vehicle or cargo, destination port, target timeline.',
    formOptional: 'optional',
    formChoose: 'Select…',
    formSubjectVehicle: 'Vehicle export',
    formSubjectContainer: 'Container shipping',
    formSubjectCustoms: 'Customs formalities',
    formSubjectOther: 'Something else',
    formConsent:
      'I agree that this information may be used to answer my enquiry.',
    formSubmit: 'Send enquiry',
    formSending: 'Sending…',
    formSuccessTitle: 'Message sent',
    formSuccessText:
      'Thank you. We will get back to you within one business day. For an immediate reply, message us on WhatsApp.',
    formErrorTitle: 'Sending failed',
    formErrorText:
      'Please try again in a moment, or contact us directly by email or WhatsApp.',
    formErrRequired: 'This field is required.',
    formErrEmail: 'Enter a valid email address.',
    formErrMessage: 'Please give us a little more detail (20 characters minimum).',
    formErrConsent: 'Please tick this box to continue.',
    formNoJs:
      'This form requires JavaScript. You can also write to us directly at the address above.',
    metaDescServices:
      'Vehicle export, container shipping and customs formalities between Finland and West Africa. Get a tailored quote within one business day.',
    metaDescDestinations:
      'Douala, Abidjan, Dakar, Cotonou, Lomé, Tema, Lagos and Matadi: the ports we serve from Helsinki, Antwerp, Rotterdam and Hamburg.',
    metaDescAbout:
      'Dommo Global Shipping Oy is a Finnish company based in Helsinki, organising sea freight of vehicles and goods to West and Central Africa.',
    metaDescContact:
      'Contact Dommo Global Shipping in Helsinki for a free quote on your shipment to West Africa. We reply within one business day.',
  },

  fi: {
    skipToContent: 'Siirry sisältöön',
    langLabel: 'Kieli',
    navQuote: 'Pyydä tarjous',
    menuOpen: 'Avaa valikko',
    menuClose: 'Sulje valikko',

    heroEyebrow: 'Suomalainen huolitsija · Y-tunnus 3615520-7',
    heroHighlight: 'Logistiikkasiltasi',
    heroScroll: 'Tutustu',

    corridorLabel: 'Reitti',
    corridorTitle: 'Yksi meriväylä, kaksi maanosaa',
    corridorText:
      'Kokoamme ajoneuvosi ja rahtisi Suomessa ja Pohjois-Euroopan suurimmissa satamissa ja kuljetamme ne Länsi- ja Keski-Afrikan tärkeimpiin satamiin.',
    corridorFrom: 'Lähtö Euroopasta',
    corridorTo: 'Saapuminen Afrikkaan',
    corridorFromValue: 'Suomi, Belgia, Alankomaat, Saksa',
    corridorToValue: 'Länsi- ja Keski-Afrikka',

    processLabel: 'Näin se toimii',
    processTitle: 'Neljä vaihetta, ei katvealueita',
    processSubtitle:
      'Yksi yhteyshenkilö ensimmäisestä puhelusta määräsataman luovutukseen asti.',
    process1Title: 'Pyyntösi',
    process1Desc:
      'Kerro ajoneuvo tai rahti, kohdesatama ja aikataulu. Palaamme selkeällä tarjouksella.',
    process2Title: 'Nouto',
    process2Desc:
      'Järjestämme kuljetuksen terminaaliin ja valmistelemme kaikki vientiasiakirjat.',
    process3Title: 'Merikuljetus',
    process3Desc:
      'Lastaus, konossementti, lähtö. Saat seurantatiedot ja alkuperäiset asiakirjat.',
    process4Title: 'Saapuminen ja tullaus',
    process4Desc:
      'Paikalliset kumppanimme ottavat vastuun määräsatamassa sujuvaa tullausta varten.',

    trustLabel: 'Oikeudellinen asema',
    trustTitle: 'Suomalainen yritys, ei välikäsi',
    trustText:
      'Dommo Global Shipping Oy on rekisteröity Suomen kaupparekisteriin (PRH) ja toimii Euroopan unionin lainsäädännön mukaisesti.',

    destPort: 'Satama',
    destCountry: 'Maa',
    destStatus: 'Liikennöinti',
    destActive: 'Säännöllinen',
    destOnRequest: 'Pyynnöstä',
    destMapTitle: 'Liikennöidyt satamat',
    destDisclaimer:
      'Lista muuttuu käytettävissä olevien kiertojen mukaan. Ota yhteyttä varmistaaksesi liikennöinnin satamaasi.',

    contactDirectLabel: 'Jutellaan',
    contactHoursTitle: 'Aukioloajat',
    contactHoursValue: 'Maanantai – perjantai, 9.00 – 17.00 (EET)',
    contactDirectNote:
      'Jos haluat vastauksen heti, kirjoita meille suoraan. Alla oleva lomake sopii paremmin yksityiskohtaisiin tarjouspyyntöihin.',
    contactCallAction: 'Soita',
    contactMailAction: 'Lähetä sähköpostia',

    ctaFinalLabel: 'Seuraava askel',
    backHome: 'Takaisin etusivulle',
    notFoundTitle: 'Sivua ei löydy',
    notFoundText: 'Tätä sivua ei ole olemassa tai se on siirretty.',

    formLabel: 'Yhteydenottolomake',
    formTitle: 'Kerro meille kuljetuksestasi',
    formIntro:
      'Mitä tarkemmin kuvailet, sitä tarkempi tarjous. Vastaamme yhden arkipäivän kuluessa.',
    formName: 'Koko nimi',
    formEmail: 'Sähköposti',
    formPhone: 'Puhelin',
    formSubject: 'Mitä tarvitset?',
    formMessage: 'Viestisi',
    formMessageHint:
      'Ajoneuvon tai rahdin tyyppi, määräsatama, toivottu aikataulu.',
    formOptional: 'valinnainen',
    formChoose: 'Valitse…',
    formSubjectVehicle: 'Ajoneuvon vienti',
    formSubjectContainer: 'Konttikuljetus',
    formSubjectCustoms: 'Tullimuodollisuudet',
    formSubjectOther: 'Muu asia',
    formConsent:
      'Hyväksyn, että näitä tietoja käytetään kyselyyni vastaamiseen.',
    formSubmit: 'Lähetä pyyntö',
    formSending: 'Lähetetään…',
    formSuccessTitle: 'Viesti lähetetty',
    formSuccessText:
      'Kiitos. Palaamme asiaan yhden arkipäivän kuluessa. Jos haluat vastauksen heti, lähetä viesti WhatsAppissa.',
    formErrorTitle: 'Lähetys epäonnistui',
    formErrorText:
      'Yritä hetken kuluttua uudelleen tai ota yhteyttä suoraan sähköpostitse tai WhatsAppissa.',
    formErrRequired: 'Tämä kenttä on pakollinen.',
    formErrEmail: 'Anna kelvollinen sähköpostiosoite.',
    formErrMessage: 'Kerro hieman tarkemmin (vähintään 20 merkkiä).',
    formErrConsent: 'Rastita tämä ruutu jatkaaksesi.',
    formNoJs:
      'Tämä lomake vaatii JavaScriptin. Voit myös kirjoittaa meille suoraan yllä olevaan osoitteeseen.',
    metaDescServices:
      'Ajoneuvojen vienti, konttikuljetukset ja tullimuodollisuudet Suomen ja Länsi-Afrikan välillä. Räätälöity tarjous yhdessä arkipäivässä.',
    metaDescDestinations:
      'Douala, Abidjan, Dakar, Cotonou, Lomé, Tema, Lagos ja Matadi: satamat, joihin liikennöimme Helsingistä, Antwerpenistä, Rotterdamista ja Hampurista.',
    metaDescAbout:
      'Dommo Global Shipping Oy on helsinkiläinen yritys, joka järjestää ajoneuvojen ja tavaroiden merikuljetuksia Länsi- ja Keski-Afrikkaan.',
    metaDescContact:
      'Ota yhteyttä Dommo Global Shippingiin Helsingissä ja pyydä ilmainen tarjous kuljetuksestasi Länsi-Afrikkaan. Vastaamme yhdessä arkipäivässä.',
  },
} as const;

export const ui = {
  fr: { ...base.fr, ...extra.fr },
  en: { ...base.en, ...extra.en },
  fi: { ...base.fi, ...extra.fi },
} as const;

/** Toute cle doit exister en francais : le build casse sinon. */
export type UIKey = keyof (typeof ui)['fr'];

export function useTranslations(locale: Locale) {
  return function t(key: UIKey): string {
    const dict = ui[locale] as Record<string, string>;
    return dict[key] ?? (ui[defaultLocale] as Record<string, string>)[key];
  };
}
