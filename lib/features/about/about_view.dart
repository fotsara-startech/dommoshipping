import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/layout/page_scaffold.dart';
import '../../shared/layout/responsive.dart';
import '../../shared/widgets/section_title.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(body: Column(children: [_AboutHero(), _MissionVisionSection(), _TeamSection(), _LegalSection(), _ValuesSection()]));
  }
}

class _AboutHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 280,
      color: AppColors.primary,
      child: Center(
        child: Text(
          l.aboutPageTitle,
          style: GoogleFonts.inter(fontSize: 40, fontWeight: FontWeight.w700, color: Colors.white),
        ),
      ),
    );
  }
}

class _MissionVisionSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      color: AppColors.backgroundLight,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 72),
      child: isMobile
          ? Column(
              children: [
                _MissionCard(l: l),
                const SizedBox(height: 24),
                _VisionCard(l: l),
                const SizedBox(height: 24),
                _FoundedCard(l: l),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _MissionCard(l: l)),
                const SizedBox(width: 24),
                Expanded(child: _VisionCard(l: l)),
                const SizedBox(width: 24),
                Expanded(child: _FoundedCard(l: l)),
              ],
            ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final Color iconBg;
  final Color iconColor;

  const _InfoCard({required this.icon, required this.title, required this.text, required this.iconBg, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.backgroundSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: iconColor, size: 26),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 12),
          Text(text, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.6)),
        ],
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  final AppLocalizations l;
  const _MissionCard({required this.l});
  @override
  Widget build(BuildContext context) =>
      _InfoCard(icon: Icons.flag_outlined, title: l.aboutMissionTitle, text: l.aboutMissionText, iconBg: AppColors.primary.withOpacity(0.08), iconColor: AppColors.primary);
}

class _VisionCard extends StatelessWidget {
  final AppLocalizations l;
  const _VisionCard({required this.l});
  @override
  Widget build(BuildContext context) =>
      _InfoCard(icon: Icons.visibility_outlined, title: l.aboutVisionTitle, text: l.aboutVisionText, iconBg: AppColors.secondary.withOpacity(0.08), iconColor: AppColors.secondary);
}

class _FoundedCard extends StatelessWidget {
  final AppLocalizations l;
  const _FoundedCard({required this.l});
  @override
  Widget build(BuildContext context) =>
      _InfoCard(icon: Icons.calendar_today_outlined, title: l.aboutFoundedTitle, text: l.aboutFoundedText, iconBg: AppColors.accent.withOpacity(0.10), iconColor: AppColors.accent);
}

class _TeamSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      color: AppColors.backgroundSecondary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 72),
      child: Column(
        children: [
          SectionTitle(title: l.teamTitle),
          const SizedBox(height: 48),
          _TeamCard(name: l.ceoName, role: l.ceoRole),
        ],
      ),
    );
  }
}

class _TeamCard extends StatelessWidget {
  final String name;
  final String role;
  const _TeamCard({required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 320),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: AppColors.primary.withOpacity(0.10),
            child: const Icon(Icons.person, size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          Text(
            name,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 8),
          Text(
            role,
            style: GoogleFonts.inter(fontSize: 14, color: AppColors.secondary, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _LegalSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      color: AppColors.backgroundLight,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
      child: Column(
        children: [
          SectionTitle(title: l.legalTitle),
          const SizedBox(height: 32),
          Container(
            constraints: const BoxConstraints(maxWidth: 700),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: AppColors.backgroundSecondary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.legalText, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.6)),
                const SizedBox(height: 20),
                _LegalBadge(text: l.ytunnus, icon: Icons.business_outlined),
                const SizedBox(height: 10),
                _LegalBadge(text: l.registeredSince, icon: Icons.calendar_today_outlined),
                const SizedBox(height: 10),
                _LegalBadge(text: l.euCompany, icon: Icons.flag_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegalBadge extends StatelessWidget {
  final String text;
  final IconData icon;
  const _LegalBadge({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.accent, size: 18),
        const SizedBox(width: 10),
        Text(
          text,
          style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
      ],
    );
  }
}

class _ValuesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final values = [(Icons.verified_outlined, l.value1), (Icons.visibility_outlined, l.value2), (Icons.people_outline, l.value3), (Icons.workspace_premium_outlined, l.value4)];

    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
      child: Column(
        children: [
          SectionTitle(title: l.valuesTitle, titleColor: AppColors.white),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: values.map((v) => _ValueChip(icon: v.$1, label: v.$2)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ValueChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ValueChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.accent, size: 20),
          const SizedBox(width: 10),
          Text(
            label,
            style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
