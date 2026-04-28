import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 768;
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= 768 && w < 1024;
  }

  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1024;

  static double horizontalPadding(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    if (w < 768) return 24;
    if (w < 1024) return 48;
    return 80;
  }

  static double maxContentWidth(BuildContext context) {
    return MediaQuery.of(context).size.width > 1440 ? 1440 : double.infinity;
  }
}
