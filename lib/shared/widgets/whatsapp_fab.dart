import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';

class WhatsAppFab extends StatelessWidget {
  const WhatsAppFab({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Chat on WhatsApp',
      child: FloatingActionButton(
        onPressed: () async {
          final uri = Uri.parse(AppConstants.whatsappUrl);
          if (await canLaunchUrl(uri)) {
            launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
        backgroundColor: const Color(0xFF25D366),
        child: const Icon(Icons.chat, color: Colors.white, size: 28),
      ),
    );
  }
}
