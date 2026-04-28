import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class LanguageController extends GetxController {
  final currentLocale = const Locale('fr').obs;

  void changeLanguage(Locale locale) {
    currentLocale.value = locale;
    Get.updateLocale(locale);
  }
}

class LanguageSelector extends StatelessWidget {
  final bool expanded;
  const LanguageSelector({super.key, this.expanded = false});

  static const _langs = [('🇫🇷', 'FR', Locale('fr')), ('🇬🇧', 'EN', Locale('en')), ('🇫🇮', 'FI', Locale('fi'))];

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<LanguageController>();
    if (expanded) {
      return Obx(
        () => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _langs.map((l) {
            final active = ctrl.currentLocale.value.languageCode == l.$2.toLowerCase();
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () => ctrl.changeLanguage(l.$3),
                child: Text(
                  '${l.$1} ${l.$2}',
                  style: GoogleFonts.inter(fontWeight: active ? FontWeight.w700 : FontWeight.w400, color: active ? AppColors.primary : AppColors.textSecondary),
                ),
              ),
            );
          }).toList(),
        ),
      );
    }

    return Obx(
      () => PopupMenuButton<Locale>(
        tooltip: 'Language',
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_langs.firstWhere((l) => l.$3.languageCode == ctrl.currentLocale.value.languageCode, orElse: () => _langs.first).$1, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 4),
              Text(
                ctrl.currentLocale.value.languageCode.toUpperCase(),
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary),
              ),
              const Icon(Icons.arrow_drop_down, color: AppColors.primary, size: 18),
            ],
          ),
        ),
        itemBuilder: (_) => _langs
            .map(
              (l) => PopupMenuItem(
                value: l.$3,
                child: Row(
                  children: [
                    Text(l.$1, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    Text(l.$2, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            )
            .toList(),
        onSelected: ctrl.changeLanguage,
      ),
    );
  }
}
