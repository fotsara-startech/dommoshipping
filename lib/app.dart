import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'core/bindings/app_bindings.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/about/about_view.dart';
import 'features/contact/contact_view.dart';
import 'features/destinations/destinations_view.dart';
import 'features/home/home_view.dart';
import 'features/legal/legal_view.dart';
import 'features/services/services_view.dart';
import 'shared/widgets/language_selector.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Dommo Global Shipping',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: BindingsBuilder(() {
        Get.put(LanguageController());
      }),
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('fr'),
      getPages: [
        GetPage(name: AppRoutes.home, page: () => const HomeView(), binding: HomeBinding()),
        GetPage(name: AppRoutes.services, page: () => const ServicesView(), binding: ServicesBinding()),
        GetPage(name: AppRoutes.destinations, page: () => const DestinationsView(), binding: DestinationsBinding()),
        GetPage(name: AppRoutes.about, page: () => const AboutView(), binding: AboutBinding()),
        GetPage(name: AppRoutes.contact, page: () => const ContactView(), binding: ContactBinding()),
        GetPage(name: AppRoutes.legal, page: () => const LegalView()),
      ],
      initialRoute: AppRoutes.home,
    );
  }
}
