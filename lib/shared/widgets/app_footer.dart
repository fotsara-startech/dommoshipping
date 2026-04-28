import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../layout/responsive.dart';
import 'package:url_launcher/url_launcher.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.isMobile(context) ? 24 : 80, vertical: 48),
      child: Column(
        children: [
          Responsive.isMobile(context) ? _FooterMobile() : _FooterDesktop(),
          const SizedBox(height: 32),
          const Divider(color: Colors.white24),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            children: [
              Text('© 2026 Dommo Global Shipping Oy — Tous droits réservés', style: GoogleFonts.inter(color: Colors.white60, fontSize: 13)),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.legal),
                child: Text(
                  'Mentions légales',
                  style: GoogleFonts.inter(color: Colors.white70, fontSize: 13, decoration: TextDecoration.underline, decorationColor: Colors.white70),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterDesktop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: _FooterBrand()),
        const SizedBox(width: 48),
        Expanded(flex: 2, child: _FooterLinks()),
        const SizedBox(width: 48),
        Expanded(flex: 2, child: _FooterContact()),
      ],
    );
  }
}

class _FooterMobile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_FooterBrand(), const SizedBox(height: 32), _FooterLinks(), const SizedBox(height: 32), _FooterContact()]);
  }
}

class _FooterBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.anchor, color: Colors.white, size: 28),
            const SizedBox(width: 8),
            Text(
              'Dommo Global Shipping',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text('Votre transitaire de confiance entre l\'Europe et l\'Afrique.', style: GoogleFonts.inter(color: Colors.white70, fontSize: 14, height: 1.6)),
        const SizedBox(height: 16),
        Row(
          children: [
            _SocialIcon(
              icon: Icons.facebook,
              onTap: () async {
                final uri = Uri.parse(AppConstants.facebookUrl);
                if (await canLaunchUrl(uri)) launchUrl(uri, mode: LaunchMode.externalApplication);
              },
            ),
            const SizedBox(width: 12),
            _SocialIcon(
              icon: Icons.chat,
              onTap: () async {
                final uri = Uri.parse(AppConstants.whatsappUrl);
                if (await canLaunchUrl(uri)) launchUrl(uri, mode: LaunchMode.externalApplication);
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SocialIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  final _links = const [('Accueil', AppRoutes.home), ('Services', AppRoutes.services), ('Destinations', AppRoutes.destinations), ('À propos', AppRoutes.about), ('Contact', AppRoutes.contact)];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Liens rapides',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        ..._links.map(
          (l) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () => Get.toNamed(l.$2),
              child: Text(l.$1, style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterContact extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact rapide',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        _ContactRow(icon: Icons.location_on_outlined, text: AppConstants.address),
        const SizedBox(height: 10),
        _ContactRow(icon: Icons.phone_outlined, text: AppConstants.phoneDisplay),
        const SizedBox(height: 10),
        _ContactRow(icon: Icons.email_outlined, text: AppConstants.email),
        const SizedBox(height: 8),
        Text('Y-tunnus: ${AppConstants.ytunnus}', style: GoogleFonts.inter(color: Colors.white38, fontSize: 12)),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _ContactRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white60, size: 16),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
        ),
      ],
    );
  }
}
