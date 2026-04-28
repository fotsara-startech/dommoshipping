import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../layout/responsive.dart';
import 'language_selector.dart';
import 'package:google_fonts/google_fonts.dart';

class AppHeader extends StatefulWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  bool _scrolled = false;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n is ScrollUpdateNotification) {
          setState(() => _scrolled = n.metrics.pixels > 10);
        }
        return false;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          boxShadow: _scrolled ? [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 2))] : [],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(height: 70, child: Responsive.isMobile(context) ? _MobileHeader() : _DesktopHeader()),
          ),
        ),
      ),
    );
  }
}

class _DesktopHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(children: [_Logo(), const Spacer(), _NavLinks(), const SizedBox(width: 24), const LanguageSelector()]);
  }
}

class _MobileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Logo(),
        const Spacer(),
        const LanguageSelector(),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.menu, color: AppColors.primary),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ],
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.home),
      child: Row(
        children: [
          const Icon(Icons.anchor, color: AppColors.primary, size: 28),
          const SizedBox(width: 8),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dommo Global',
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.primary, height: 1.1),
              ),
              Text(
                'Shipping',
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.secondary, height: 1.1),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavLinks extends StatelessWidget {
  final List<_NavItem> items = const [
    _NavItem(label: 'Home', route: AppRoutes.home),
    _NavItem(label: 'Services', route: AppRoutes.services),
    _NavItem(label: 'Destinations', route: AppRoutes.destinations),
    _NavItem(label: 'About', route: AppRoutes.about),
    _NavItem(label: 'Contact', route: AppRoutes.contact),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(children: items.map((item) => _NavLinkButton(item: item)).toList());
  }
}

class _NavItem {
  final String label;
  final String route;
  const _NavItem({required this.label, required this.route});
}

class _NavLinkButton extends StatefulWidget {
  final _NavItem item;
  const _NavLinkButton({required this.item});

  @override
  State<_NavLinkButton> createState() => _NavLinkButtonState();
}

class _NavLinkButtonState extends State<_NavLinkButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isActive = Get.currentRoute == widget.item.route;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: TextButton(
        onPressed: () => Get.toNamed(widget.item.route),
        child: Text(
          widget.item.label,
          style: GoogleFonts.inter(fontSize: 15, fontWeight: isActive ? FontWeight.w600 : FontWeight.w400, color: isActive || _hovered ? AppColors.primary : AppColors.textSecondary),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Home', AppRoutes.home, Icons.home_outlined),
      ('Services', AppRoutes.services, Icons.miscellaneous_services_outlined),
      ('Destinations', AppRoutes.destinations, Icons.map_outlined),
      ('About', AppRoutes.about, Icons.info_outlined),
      ('Contact', AppRoutes.contact, Icons.contact_mail_outlined),
    ];

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppColors.primary),
            child: Row(
              children: [
                const Icon(Icons.anchor, color: Colors.white, size: 32),
                const SizedBox(width: 12),
                Text(
                  'Dommo Global\nShipping',
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          ...items.map(
            (item) => ListTile(
              leading: Icon(item.$3, color: AppColors.primary),
              title: Text(item.$1, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                Get.toNamed(item.$2);
              },
            ),
          ),
          const Spacer(),
          const Padding(padding: EdgeInsets.all(16), child: LanguageSelector(expanded: true)),
        ],
      ),
    );
  }
}
