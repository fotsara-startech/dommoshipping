import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';

class ContactController extends GetxController {
  Future<void> openWhatsApp() async {
    final uri = Uri.parse(AppConstants.whatsappUrl);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> openEmail() async {
    final uri = Uri.parse('mailto:${AppConstants.email}');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> openPhone() async {
    final uri = Uri.parse('tel:${AppConstants.phone}');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> openFacebook() async {
    final uri = Uri.parse(AppConstants.facebookUrl);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
