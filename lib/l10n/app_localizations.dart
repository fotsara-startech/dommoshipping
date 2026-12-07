import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fi'),
    Locale('fr')
  ];

  /// No description provided for @appName.
  ///
  /// In fr, this message translates to:
  /// **'Dommo Global Shipping'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In fr, this message translates to:
  /// **'Votre pont logistique entre l\'Europe et l\'Afrique'**
  String get tagline;

  /// No description provided for @metaDescription.
  ///
  /// In fr, this message translates to:
  /// **'Dommo Global Shipping, société finlandaise basée à Kerava, spécialisée dans l\'export de véhicules et le transport de conteneurs entre l\'Europe et l\'Afrique.'**
  String get metaDescription;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navServices.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get navServices;

  /// No description provided for @navDestinations.
  ///
  /// In fr, this message translates to:
  /// **'Destinations'**
  String get navDestinations;

  /// No description provided for @navAbout.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get navAbout;

  /// No description provided for @navContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get navContact;

  /// No description provided for @heroSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Transitaire finlandais spécialisé dans l\'export de véhicules et le transport par conteneurs entre l\'Europe et l\'Afrique.'**
  String get heroSubtitle;

  /// No description provided for @heroCta.
  ///
  /// In fr, this message translates to:
  /// **'Nous contacter'**
  String get heroCta;

  /// No description provided for @heroCtaSecondary.
  ///
  /// In fr, this message translates to:
  /// **'Nos services'**
  String get heroCtaSecondary;

  /// No description provided for @statsSpecialty.
  ///
  /// In fr, this message translates to:
  /// **'Spécialité'**
  String get statsSpecialty;

  /// No description provided for @statsSpecialtyValue.
  ///
  /// In fr, this message translates to:
  /// **'Europe → Afrique'**
  String get statsSpecialtyValue;

  /// No description provided for @statsContainers.
  ///
  /// In fr, this message translates to:
  /// **'Conteneurs'**
  String get statsContainers;

  /// No description provided for @statsContainersValue.
  ///
  /// In fr, this message translates to:
  /// **'LCL & FCL'**
  String get statsContainersValue;

  /// No description provided for @statsExport.
  ///
  /// In fr, this message translates to:
  /// **'Export'**
  String get statsExport;

  /// No description provided for @statsExportValue.
  ///
  /// In fr, this message translates to:
  /// **'Véhicules & marchandises'**
  String get statsExportValue;

  /// No description provided for @servicesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nos Services'**
  String get servicesTitle;

  /// No description provided for @servicesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Des solutions logistiques complètes pour vos expéditions'**
  String get servicesSubtitle;

  /// No description provided for @service1Title.
  ///
  /// In fr, this message translates to:
  /// **'Export de Véhicules'**
  String get service1Title;

  /// No description provided for @service1Desc.
  ///
  /// In fr, this message translates to:
  /// **'Export de voitures et véhicules d\'occasion depuis l\'Europe vers l\'Afrique. Gestion complète des documents et coordination portuaire.'**
  String get service1Desc;

  /// No description provided for @service2Title.
  ///
  /// In fr, this message translates to:
  /// **'Transport par Conteneurs'**
  String get service2Title;

  /// No description provided for @service2Desc.
  ///
  /// In fr, this message translates to:
  /// **'Expéditions FCL (conteneur complet) et LCL (groupage). Optimisation du remplissage et suivi complet.'**
  String get service2Desc;

  /// No description provided for @service3Title.
  ///
  /// In fr, this message translates to:
  /// **'Coordination Logistique'**
  String get service3Title;

  /// No description provided for @service3Desc.
  ///
  /// In fr, this message translates to:
  /// **'Accompagnement complet de A à Z pour toutes vos formalités douanières et administratives.'**
  String get service3Desc;

  /// No description provided for @learnMore.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get learnMore;

  /// No description provided for @whyUsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi nous choisir ?'**
  String get whyUsTitle;

  /// No description provided for @why1Title.
  ///
  /// In fr, this message translates to:
  /// **'Fiabilité'**
  String get why1Title;

  /// No description provided for @why1Desc.
  ///
  /// In fr, this message translates to:
  /// **'Engagements tenus, délais respectés, communication transparente à chaque étape.'**
  String get why1Desc;

  /// No description provided for @why2Title.
  ///
  /// In fr, this message translates to:
  /// **'Expertise'**
  String get why2Title;

  /// No description provided for @why2Desc.
  ///
  /// In fr, this message translates to:
  /// **'Maîtrise des procédures d\'export, des réglementations douanières et des routes maritimes.'**
  String get why2Desc;

  /// No description provided for @why3Title.
  ///
  /// In fr, this message translates to:
  /// **'Réseau Afrique'**
  String get why3Title;

  /// No description provided for @why3Desc.
  ///
  /// In fr, this message translates to:
  /// **'Partenaires locaux dans les principaux ports africains pour un dédouanement fluide.'**
  String get why3Desc;

  /// No description provided for @why4Title.
  ///
  /// In fr, this message translates to:
  /// **'Basé en Finlande (UE)'**
  String get why4Title;

  /// No description provided for @why4Desc.
  ///
  /// In fr, this message translates to:
  /// **'Société officielle finlandaise, opérant dans le cadre juridique de l\'Union Européenne.'**
  String get why4Desc;

  /// No description provided for @aboutTeaserTitle.
  ///
  /// In fr, this message translates to:
  /// **'Qui sommes-nous ?'**
  String get aboutTeaserTitle;

  /// No description provided for @aboutTeaserText.
  ///
  /// In fr, this message translates to:
  /// **'Fondée en avril 2026 à Kerava, Finlande, Dommo Global Shipping est née d\'une vision : rendre la logistique internationale accessible, fiable et humaine pour la diaspora africaine et les entreprises importatrices.'**
  String get aboutTeaserText;

  /// No description provided for @aboutCta.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get aboutCta;

  /// No description provided for @ctaBannerText.
  ///
  /// In fr, this message translates to:
  /// **'Prêt à expédier ? Contactez-nous dès aujourd\'hui.'**
  String get ctaBannerText;

  /// No description provided for @ctaBannerButton.
  ///
  /// In fr, this message translates to:
  /// **'Nous contacter'**
  String get ctaBannerButton;

  /// No description provided for @servicesPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nos Services'**
  String get servicesPageTitle;

  /// No description provided for @servicesPageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Solutions complètes pour vos expéditions Europe-Afrique'**
  String get servicesPageSubtitle;

  /// No description provided for @service1Detail1.
  ///
  /// In fr, this message translates to:
  /// **'Gestion des documents d\'exportation'**
  String get service1Detail1;

  /// No description provided for @service1Detail2.
  ///
  /// In fr, this message translates to:
  /// **'Coordination avec les terminaux portuaires'**
  String get service1Detail2;

  /// No description provided for @service1Detail3.
  ///
  /// In fr, this message translates to:
  /// **'Transport des véhicules jusqu\'au port'**
  String get service1Detail3;

  /// No description provided for @service1Pricing.
  ///
  /// In fr, this message translates to:
  /// **'Commission : 1 - 12% du prix du transport'**
  String get service1Pricing;

  /// No description provided for @service2Detail1.
  ///
  /// In fr, this message translates to:
  /// **'Optimisation du remplissage du conteneur'**
  String get service2Detail1;

  /// No description provided for @service2Detail2.
  ///
  /// In fr, this message translates to:
  /// **'Suivi du conteneur en temps réel'**
  String get service2Detail2;

  /// No description provided for @service2Detail3.
  ///
  /// In fr, this message translates to:
  /// **'Documentation complète et dédouanement'**
  String get service2Detail3;

  /// No description provided for @service2Pricing.
  ///
  /// In fr, this message translates to:
  /// **'Marge : 10% à 30% sur le transport'**
  String get service2Pricing;

  /// No description provided for @service3Detail1.
  ///
  /// In fr, this message translates to:
  /// **'Préparation des documents douaniers'**
  String get service3Detail1;

  /// No description provided for @service3Detail2.
  ///
  /// In fr, this message translates to:
  /// **'Coordination avec les partenaires africains'**
  String get service3Detail2;

  /// No description provided for @service3Detail3.
  ///
  /// In fr, this message translates to:
  /// **'Conseil aux importateurs'**
  String get service3Detail3;

  /// No description provided for @service3Pricing.
  ///
  /// In fr, this message translates to:
  /// **'Sur devis selon la complexité'**
  String get service3Pricing;

  /// No description provided for @docsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Documents & Formalités'**
  String get docsTitle;

  /// No description provided for @docsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous gérons l\'ensemble de la documentation pour vos expéditions'**
  String get docsSubtitle;

  /// No description provided for @doc1.
  ///
  /// In fr, this message translates to:
  /// **'Bill of Lading (Connaissement)'**
  String get doc1;

  /// No description provided for @doc2.
  ///
  /// In fr, this message translates to:
  /// **'Documents d\'exportation'**
  String get doc2;

  /// No description provided for @doc3.
  ///
  /// In fr, this message translates to:
  /// **'Certificats d\'origine'**
  String get doc3;

  /// No description provided for @doc4.
  ///
  /// In fr, this message translates to:
  /// **'Déclarations douanières'**
  String get doc4;

  /// No description provided for @destinationsPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nos Destinations en Afrique'**
  String get destinationsPageTitle;

  /// No description provided for @destinationsPageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous couvrons les principaux marchés africains'**
  String get destinationsPageSubtitle;

  /// No description provided for @destinationsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Dommo Global Shipping dessert les principaux ports d\'Afrique de l\'Ouest et Centrale. Contactez-nous pour confirmer la disponibilité vers votre destination.'**
  String get destinationsIntro;

  /// No description provided for @aboutPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'À propos de nous'**
  String get aboutPageTitle;

  /// No description provided for @aboutMissionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notre Mission'**
  String get aboutMissionTitle;

  /// No description provided for @aboutMissionText.
  ///
  /// In fr, this message translates to:
  /// **'Relier l\'Europe à l\'Afrique par une logistique fiable, transparente et abordable. Nous servons en priorité la diaspora africaine, les concessionnaires automobiles et les petites entreprises importatrices.'**
  String get aboutMissionText;

  /// No description provided for @aboutVisionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notre Vision'**
  String get aboutVisionTitle;

  /// No description provided for @aboutVisionText.
  ///
  /// In fr, this message translates to:
  /// **'Devenir le transitaire de référence pour la diaspora africaine en Europe du Nord, reconnu pour notre fiabilité, notre proximité et notre expertise.'**
  String get aboutVisionText;

  /// No description provided for @aboutFoundedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fondée en 2026'**
  String get aboutFoundedTitle;

  /// No description provided for @aboutFoundedText.
  ///
  /// In fr, this message translates to:
  /// **'Dommo Global Shipping Oy a été créée le 16 avril 2026 à Kerava, Finlande, par Clotaire Aurelien Dommo Voufo, avec la vision de simplifier l\'accès à la logistique internationale.'**
  String get aboutFoundedText;

  /// No description provided for @teamTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notre Équipe'**
  String get teamTitle;

  /// No description provided for @ceoName.
  ///
  /// In fr, this message translates to:
  /// **'Clotaire Aurelien Dommo Voufo'**
  String get ceoName;

  /// No description provided for @ceoRole.
  ///
  /// In fr, this message translates to:
  /// **'CEO & Fondateur'**
  String get ceoRole;

  /// No description provided for @legalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Légalité & Confiance'**
  String get legalTitle;

  /// No description provided for @legalText.
  ///
  /// In fr, this message translates to:
  /// **'Dommo Global Shipping Oy est une société officiellement enregistrée au registre du commerce finlandais (PRH), opérant dans le cadre juridique de l\'Union Européenne.'**
  String get legalText;

  /// No description provided for @ytunnus.
  ///
  /// In fr, this message translates to:
  /// **'Y-tunnus : 3615520-7'**
  String get ytunnus;

  /// No description provided for @registeredSince.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrée depuis le 16 avril 2026'**
  String get registeredSince;

  /// No description provided for @euCompany.
  ///
  /// In fr, this message translates to:
  /// **'Société de droit finlandais (UE)'**
  String get euCompany;

  /// No description provided for @valuesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nos Valeurs'**
  String get valuesTitle;

  /// No description provided for @value1.
  ///
  /// In fr, this message translates to:
  /// **'Fiabilité'**
  String get value1;

  /// No description provided for @value2.
  ///
  /// In fr, this message translates to:
  /// **'Transparence'**
  String get value2;

  /// No description provided for @value3.
  ///
  /// In fr, this message translates to:
  /// **'Proximité'**
  String get value3;

  /// No description provided for @value4.
  ///
  /// In fr, this message translates to:
  /// **'Professionnalisme'**
  String get value4;

  /// No description provided for @contactPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contactez-nous'**
  String get contactPageTitle;

  /// No description provided for @contactPageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous sommes disponibles pour répondre à toutes vos questions'**
  String get contactPageSubtitle;

  /// No description provided for @contactAddress.
  ///
  /// In fr, this message translates to:
  /// **'Velhokuja 5, 04230 Kerava, Finlande'**
  String get contactAddress;

  /// No description provided for @contactEmail.
  ///
  /// In fr, this message translates to:
  /// **'contact@dommoshipping.com'**
  String get contactEmail;

  /// No description provided for @contactPhone.
  ///
  /// In fr, this message translates to:
  /// **'+358 44 524 4330'**
  String get contactPhone;

  /// No description provided for @contactWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp Business'**
  String get contactWhatsApp;

  /// No description provided for @contactWhatsAppAction.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir WhatsApp'**
  String get contactWhatsAppAction;

  /// No description provided for @contactMapTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notre localisation'**
  String get contactMapTitle;

  /// No description provided for @footerTagline.
  ///
  /// In fr, this message translates to:
  /// **'Votre transitaire de confiance entre l\'Europe et l\'Afrique.'**
  String get footerTagline;

  /// No description provided for @footerQuickLinks.
  ///
  /// In fr, this message translates to:
  /// **'Liens rapides'**
  String get footerQuickLinks;

  /// No description provided for @footerContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact rapide'**
  String get footerContact;

  /// No description provided for @footerRights.
  ///
  /// In fr, this message translates to:
  /// **'© 2026 Dommo Global Shipping Oy — Tous droits réservés'**
  String get footerRights;

  /// No description provided for @footerLegal.
  ///
  /// In fr, this message translates to:
  /// **'Mentions légales'**
  String get footerLegal;

  /// No description provided for @legalPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mentions légales'**
  String get legalPageTitle;

  /// No description provided for @legalCompanyName.
  ///
  /// In fr, this message translates to:
  /// **'Raison sociale : Dommo Global Shipping Oy'**
  String get legalCompanyName;

  /// No description provided for @legalYtunnus.
  ///
  /// In fr, this message translates to:
  /// **'Y-tunnus : 3615520-7'**
  String get legalYtunnus;

  /// No description provided for @legalAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse : Velhokuja 5, 04230 Kerava, Finlande'**
  String get legalAddress;

  /// No description provided for @legalManager.
  ///
  /// In fr, this message translates to:
  /// **'Responsable : Clotaire Aurelien Dommo Voufo'**
  String get legalManager;

  /// No description provided for @legalPrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get legalPrivacyTitle;

  /// No description provided for @legalPrivacyText.
  ///
  /// In fr, this message translates to:
  /// **'Ce site ne collecte aucune donnée personnelle via des formulaires. Les seules données traitées sont celles que vous nous communiquez directement par email, téléphone ou WhatsApp, dans le cadre de notre relation commerciale.'**
  String get legalPrivacyText;

  /// No description provided for @legalCookiesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Politique de cookies'**
  String get legalCookiesTitle;

  /// No description provided for @legalCookiesText.
  ///
  /// In fr, this message translates to:
  /// **'Ce site utilise uniquement des cookies techniques nécessaires à son fonctionnement. Aucun cookie de tracking ou publicitaire n\'est utilisé.'**
  String get legalCookiesText;

  /// No description provided for @whatsappFloat.
  ///
  /// In fr, this message translates to:
  /// **'Discuter sur WhatsApp'**
  String get whatsappFloat;

  /// No description provided for @getQuote.
  ///
  /// In fr, this message translates to:
  /// **'Demander un devis'**
  String get getQuote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fi', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
