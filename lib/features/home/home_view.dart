import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/layout/page_scaffold.dart';
import '../../shared/layout/responsive.dart';
import '../../shared/widgets/section_title.dart';
import '../../shared/widgets/service_card.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(body: Column(children: [_HeroSection(), _StatsSection(), _ServicesSection(), _WhyUsSection(), _AboutTeaserSection(), _CtaBannerSection()]));
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      height: isMobile ? 520 : 640,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            AppConstants.heroBg,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: AppColors.primary),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [AppColors.primary.withOpacity(0.92), AppColors.primary.withOpacity(0.70)]),
            ),
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context)),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.tagline,
                      style: GoogleFonts.inter(fontSize: isMobile ? 28 : 44, fontWeight: FontWeight.w700, color: Colors.white, height: 1.2),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      l.heroSubtitle,
                      style: GoogleFonts.inter(fontSize: isMobile ? 15 : 18, color: Colors.white.withOpacity(0.85), height: 1.6),
                    ),
                    const SizedBox(height: 36),
                    Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      children: [
                        ElevatedButton(
                          onPressed: () => Get.toNamed(AppRoutes.contact),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(l.heroCta, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                        OutlinedButton(
                          onPressed: () => Get.toNamed(AppRoutes.services),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white, width: 2),
                            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(l.heroCtaSecondary, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    final stats = [
      (Icons.directions_boat_outlined, l.statsSpecialtyValue, l.statsSpecialty),
      (Icons.inventory_2_outlined, l.statsContainersValue, l.statsContainers),
      (Icons.directions_car_outlined, l.statsExportValue, l.statsExport),
    ];

    return Container(
      color: AppColors.backgroundSecondary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 48),
      child: isMobile
          ? Column(
              children: stats
                  .map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: _StatItem(icon: s.$1, value: s.$2, label: s.$3),
                    ),
                  )
                  .toList(),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: stats.map((s) => _StatItem(icon: s.$1, value: s.$2, label: s.$3)).toList(),
            ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatItem({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 40),
        const SizedBox(height: 12),
        Text(
          value,
          style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
      ],
    );
  }
}

class _ServicesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    final cards = [
      ServiceCard(icon: Icons.directions_car_outlined, title: l.service1Title, description: l.service1Desc, learnMoreLabel: l.learnMore),
      ServiceCard(icon: Icons.inventory_2_outlined, title: l.service2Title, description: l.service2Desc, learnMoreLabel: l.learnMore),
      ServiceCard(icon: Icons.assignment_outlined, title: l.service3Title, description: l.service3Desc, learnMoreLabel: l.learnMore),
    ];

    return Container(
      color: AppColors.backgroundLight,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 72),
      child: Column(
        children: [
          SectionTitle(title: l.servicesTitle, subtitle: l.servicesSubtitle),
          const SizedBox(height: 48),
          isMobile
              ? Column(
                  children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 24), child: c)).toList(),
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: cards
                      .map(
                        (c) => Expanded(
                          child: Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: c),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _WhyUsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    final items = [
      (Icons.verified_outlined, l.why1Title, l.why1Desc),
      (Icons.workspace_premium_outlined, l.why2Title, l.why2Desc),
      (Icons.public_outlined, l.why3Title, l.why3Desc),
      (Icons.flag_outlined, l.why4Title, l.why4Desc),
    ];

    return Container(
      color: AppColors.backgroundSecondary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 72),
      child: Column(
        children: [
          SectionTitle(title: l.whyUsTitle),
          const SizedBox(height: 48),
          isMobile
              ? Column(
                  children: items
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: _WhyItem(icon: item.$1, title: item.$2, desc: item.$3),
                        ),
                      )
                      .toList(),
                )
              : GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: 3.5,
                  children: items.map((item) => _WhyItem(icon: item.$1, title: item.$2, desc: item.$3)).toList(),
                ),
        ],
      ),
    );
  }
}

class _WhyItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _WhyItem({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.accent, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 6),
              Text(desc, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
            ],
          ),
        ),
      ],
    );
  }
}

class _AboutTeaserSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      color: AppColors.backgroundLight,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 72),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AboutTeaserText(l: l),
                const SizedBox(height: 32),
                _AboutTeaserImage(),
              ],
            )
          : Row(
              children: [
                Expanded(child: _AboutTeaserText(l: l)),
                const SizedBox(width: 64),
                Expanded(child: _AboutTeaserImage()),
              ],
            ),
    );
  }
}

class _AboutTeaserText extends StatelessWidget {
  final AppLocalizations l;
  const _AboutTeaserText({required this.l});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: l.aboutTeaserTitle, alignment: CrossAxisAlignment.start),
        const SizedBox(height: 24),
        Text(l.aboutTeaserText, style: GoogleFonts.inter(fontSize: 16, color: AppColors.textSecondary, height: 1.7)),
        const SizedBox(height: 28),
        ElevatedButton(onPressed: () => Get.toNamed(AppRoutes.about), child: Text(l.aboutCta)),
      ],
    );
  }
}

class _AboutTeaserImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        AppConstants.aboutImg,
        height: 320,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          height: 320,
          color: AppColors.backgroundSecondary,
          child: const Icon(Icons.directions_boat, size: 80, color: AppColors.primary),
        ),
      ),
    );
  }
}

class _CtaBannerSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
      child: Column(
        children: [
          Text(
            l.ctaBannerText,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: isMobile ? 22 : 32, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: () => Get.toNamed(AppRoutes.contact),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(l.ctaBannerButton, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
