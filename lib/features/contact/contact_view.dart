import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/layout/page_scaffold.dart';
import '../../shared/layout/responsive.dart';
import '../../shared/widgets/section_title.dart';
import 'contact_controller.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(body: Column(children: [_ContactHero(), _ContactInfoSection(), _MapSection()]));
  }
}

class _ContactHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 280,
      color: AppColors.primary,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                l.contactPageTitle,
                style: GoogleFonts.inter(fontSize: 40, fontWeight: FontWeight.w700, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                l.contactPageSubtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 16, color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactInfoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ctrl = Get.find<ContactController>();
    final isMobile = Responsive.isMobile(context);

    final items = [
      _ContactItem(icon: Icons.location_on_outlined, label: l.contactAddress, color: AppColors.primary, onTap: null),
      _ContactItem(icon: Icons.phone_outlined, label: l.contactPhone, color: AppColors.secondary, onTap: ctrl.openPhone),
      _ContactItem(icon: Icons.email_outlined, label: l.contactEmail, color: AppColors.accent, onTap: ctrl.openEmail),
      _ContactItem(icon: Icons.chat_outlined, label: l.contactWhatsApp, color: const Color(0xFF25D366), onTap: ctrl.openWhatsApp, actionLabel: l.contactWhatsAppAction),
    ];

    return Container(
      color: AppColors.backgroundLight,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 72),
      child: Column(
        children: [
          SectionTitle(title: l.contactPageTitle),
          const SizedBox(height: 48),
          isMobile
              ? Column(
                  children: items
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _ContactCard(item: item),
                        ),
                      )
                      .toList(),
                )
              : GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 3.0,
                  children: items.map((item) => _ContactCard(item: item)).toList(),
                ),
          const SizedBox(height: 40),
          _WhatsAppButton(l: l, ctrl: ctrl),
        ],
      ),
    );
  }
}

class _ContactItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;
  final String? actionLabel;

  const _ContactItem({required this.icon, required this.label, required this.color, required this.onTap, this.actionLabel});
}

class _ContactCard extends StatelessWidget {
  final _ContactItem item;
  const _ContactCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.backgroundSecondary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: item.color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
              child: Icon(item.icon, color: item.color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.label,
                    style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
                  ),
                  if (item.actionLabel != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      item.actionLabel!,
                      style: GoogleFonts.inter(fontSize: 12, color: item.color, fontWeight: FontWeight.w600),
                    ),
                  ],
                ],
              ),
            ),
            if (item.onTap != null) Icon(Icons.arrow_forward_ios, color: AppColors.textSecondary, size: 14),
          ],
        ),
      ),
    );
  }
}

class _WhatsAppButton extends StatelessWidget {
  final AppLocalizations l;
  final ContactController ctrl;
  const _WhatsAppButton({required this.l, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: ctrl.openWhatsApp,
      icon: const Icon(Icons.chat, size: 20),
      label: Text(l.contactWhatsAppAction, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF25D366),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class _MapSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      color: AppColors.backgroundSecondary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 48),
      child: Column(
        children: [
          SectionTitle(title: l.contactMapTitle),
          const SizedBox(height: 32),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: Responsive.isMobile(context) ? 280 : 400,
              child: FlutterMap(
                options: const MapOptions(initialCenter: LatLng(AppConstants.mapLat, AppConstants.mapLng), initialZoom: 13),
                children: [
                  TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.dommoshipping.app'),
                  const MarkerLayer(
                    markers: [
                      Marker(
                        point: LatLng(AppConstants.mapLat, AppConstants.mapLng),
                        width: 48,
                        height: 48,
                        child: Icon(Icons.location_on, color: AppColors.secondary, size: 40),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
