import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Color titleColor;
  final CrossAxisAlignment alignment;

  const SectionTitle({super.key, required this.title, this.subtitle, this.titleColor = AppColors.textPrimary, this.alignment = CrossAxisAlignment.center});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          title,
          textAlign: alignment == CrossAxisAlignment.center ? TextAlign.center : TextAlign.start,
          style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, color: titleColor),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          Text(
            subtitle!,
            textAlign: alignment == CrossAxisAlignment.center ? TextAlign.center : TextAlign.start,
            style: GoogleFonts.inter(fontSize: 16, color: titleColor == AppColors.white ? Colors.white70 : AppColors.textSecondary, height: 1.6),
          ),
        ],
        const SizedBox(height: 8),
        Container(
          width: 56,
          height: 4,
          decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(2)),
        ),
      ],
    );
  }
}
