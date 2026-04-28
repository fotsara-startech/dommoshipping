import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';

class ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final String learnMoreLabel;

  const ServiceCard({super.key, required this.icon, required this.title, required this.description, required this.learnMoreLabel});

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(_hovered ? 0.12 : 0.06), blurRadius: _hovered ? 20 : 10, offset: const Offset(0, 4))],
        ),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
              child: Icon(widget.icon, color: AppColors.primary, size: 28),
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Text(widget.description, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.6)),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.services),
              child: Row(
                children: [
                  Text(
                    widget.learnMoreLabel,
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.secondary),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward, color: AppColors.secondary, size: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
