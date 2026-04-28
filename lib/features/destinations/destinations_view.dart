import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/layout/page_scaffold.dart';
import '../../shared/layout/responsive.dart';
import '../../shared/widgets/section_title.dart';
import 'package:dommo_shipping/l10n/app_localizations.dart';

class DestinationsView extends StatelessWidget {
  const DestinationsView({super.key});

  static const _destinations = [
    _Destination('Cameroun', 'Port de Douala', 4.0511, 9.7679),
    _Destination('Côte d\'Ivoire', 'Port d\'Abidjan', 5.3600, -4.0083),
    _Destination('Sénégal', 'Port de Dakar', 14.6928, -17.4467),
    _Destination('Bénin', 'Port de Cotonou', 6.3654, 2.4183),
    _Destination('Togo', 'Port de Lomé', 6.1375, 1.2123),
    _Destination('Ghana', 'Port de Tema', 5.6037, -0.1870),
    _Destination('Nigeria', 'Port de Lagos', 6.4541, 3.3947),
    _Destination('RDC', 'Port de Matadi', -5.8167, 13.4500),
  ];

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      body: Column(
        children: [
          _DestinationsHero(),
          _MapSection(destinations: _destinations),
          _DestinationsList(destinations: _destinations),
        ],
      ),
    );
  }
}

class _Destination {
  final String country;
  final String port;
  final double lat;
  final double lng;
  const _Destination(this.country, this.port, this.lat, this.lng);
}

class _DestinationsHero extends StatelessWidget {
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
                l.destinationsPageTitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 40, fontWeight: FontWeight.w700, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                l.destinationsPageSubtitle,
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

class _MapSection extends StatelessWidget {
  final List<_Destination> destinations;
  const _MapSection({required this.destinations});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundSecondary,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 48),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: Responsive.isMobile(context) ? 300 : 480,
          child: FlutterMap(
            options: MapOptions(initialCenter: const LatLng(5.0, 15.0), initialZoom: Responsive.isMobile(context) ? 2.5 : 3.2),
            children: [
              TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.dommoshipping.app'),
              MarkerLayer(
                markers: destinations
                    .map(
                      (d) => Marker(
                        point: LatLng(d.lat, d.lng),
                        width: 40,
                        height: 40,
                        child: Tooltip(
                          message: '${d.country} — ${d.port}',
                          child: const Icon(Icons.location_on, color: AppColors.secondary, size: 36),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DestinationsList extends StatelessWidget {
  final List<_Destination> destinations;
  const _DestinationsList({required this.destinations});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      color: AppColors.backgroundLight,
      padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 64),
      child: Column(
        children: [
          SectionTitle(title: l.destinationsPageTitle),
          const SizedBox(height: 16),
          Text(
            l.destinationsIntro,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.6),
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (Responsive.isTablet(context) ? 2 : 4),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: isMobile ? 4 : 2.2,
            ),
            itemCount: destinations.length,
            itemBuilder: (_, i) => _DestinationCard(dest: destinations[i]),
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final _Destination dest;
  const _DestinationCard({required this.dest});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.anchor, color: AppColors.secondary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  dest.country,
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                ),
                Text(dest.port, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
