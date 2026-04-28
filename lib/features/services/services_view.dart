import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/layout/page_scaffold.dart';
import '../../shared/layout/responsive.dart';
import '../../shared/widgets/section_title.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(body: Column(children: [_ServicesHero(), _ServicesDetail(), _DocumentsSection()]));
  }
}

class _ServicesHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 280,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            AppConstants.servicesBg,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: AppColors.primary),
          ),
          Container(color: AppColors.primary.withOpacity(0.80)),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l.servicesPageTitle,
                  style: GoogleFonts.inter(fontSize: 40, fontWeight: FontWeight.w700, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(l.servicesPageSubtitle, style: GoogleFonts.inter(fontSize: 16, color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServicesDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final services = [
      _ServiceData(
        icon: Icons.directions_car_outlined,
        title: l.service1Title,
        description: l.service1Desc,
        details: [l.service1Detail1, l.service1Detail2, l.service1Detail3],
        pricing: l.service1Pricing,
        color: AppColors.backgroundLight,
      ),
      _ServiceData(
        icon: Icons.inventory_2_outlined,
        title: l.service2Title,
        description: l.service2Desc,
        details: [l.service2Detail1, l.service2Detail2, l.service2Detail3],
        pricing: l.service2Pricing,
        color: AppColors.backgroundSecondary,
      ),
      _ServiceData(
        icon: Icons.assignment_outlined,
        title: l.service3Title,
        description: l.service3Desc,
        details: [l.service3Detail1, l.service3Detail2, l.service3Detail3],
        pricing: l.service3Pricing,
        color: AppColors.backgroundLight,
      ),
    ];

    return Column(children: services.map((s) => _ServiceDetailSection(data: s)).toList());
  }
}

class _ServiceData {
  final IconData icon;
  final String title;
  final String description;
  final List<String> details;
  final String pricing;
  final Color color;

  const _ServiceData({required this.icon, required this.title, required this.description, required this.details, required this.pricing, required this.color});
}

class _ServiceDetailSection extends StatelessWidget {
  final _ServiceData data;
  const _ServiceDetailSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      color: data.color,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ServiceIcon(icon: data.icon),
                const SizedBox(height: 24),
                _ServiceContent(data: data),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ServiceIcon(icon: data.icon),
                const SizedBox(width: 48),
                Expanded(child: _ServiceContent(data: data)),
              ],
            ),
    );
  }
}

class _ServiceIcon extends StatelessWidget {
  final IconData icon;
  const _ServiceIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(16)),
      child: Icon(icon, color: AppColors.primary, size: 40),
    );
  }
}

class _ServiceContent extends StatelessWidget {
  final _ServiceData data;
  const _ServiceContent({required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.title,
          style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 12),
        Text(data.description, style: GoogleFonts.inter(fontSize: 16, color: AppColors.textSecondary, height: 1.6)),
        const SizedBox(height: 20),
        ...data.details.map(
          (d) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline, color: AppColors.accent, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(d, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textPrimary)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.accent.withOpacity(0.10),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.accent.withOpacity(0.3)),
          ),
          child: Text(
            data.pricing,
            style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.accent),
          ),
        ),
      ],
    );
  }
}

class _DocumentsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final docs = <String>[l.doc1, l.doc2, l.doc3, l.doc4];

    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
      child: Column(
        children: [
          SectionTitle(title: l.docsTitle, subtitle: l.docsSubtitle, titleColor: AppColors.white),
          const SizedBox(height: 40),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: docs
                .map(
                  (d) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.description_outlined, color: Colors.white70, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          d,
                          style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
