import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/layout/page_scaffold.dart';
import '../../shared/layout/responsive.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';

class LegalView extends StatelessWidget {
  const LegalView({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PageScaffold(
      body: Container(
        color: AppColors.backgroundLight,
        padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.legalPageTitle,
                style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
              const SizedBox(height: 32),
              _LegalBlock(title: 'Informations légales', items: [l.legalCompanyName, l.legalYtunnus, l.legalAddress, l.legalManager]),
              const SizedBox(height: 32),
              _LegalSection(title: l.legalPrivacyTitle, content: l.legalPrivacyText),
              const SizedBox(height: 32),
              _LegalSection(title: l.legalCookiesTitle, content: l.legalCookiesText),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegalBlock extends StatelessWidget {
  final String title;
  final List<String> items;
  const _LegalBlock({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.backgroundSecondary,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(item, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textPrimary, height: 1.5)),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _LegalSection extends StatelessWidget {
  final String title;
  final String content;
  const _LegalSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 12),
        Text(content, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.7)),
      ],
    );
  }
}
