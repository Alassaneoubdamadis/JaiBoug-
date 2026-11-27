import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../api/client.dart';
import '../theme.dart';
import 'detail_screen.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({
    super.key,
    required this.lat,
    required this.lng,
    required this.destination,
    this.destLat,
    this.destLng,
  });

  final double lat;
  final double lng;
  final String destination;
  final double? destLat;
  final double? destLng;

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  late Future<RoutesResponse> _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    setState(() {
      _future = ApiClient().fetchRoutes(
        lat: widget.lat,
        lng: widget.lng,
        destination:
            widget.destLat != null ? null : widget.destination,
        destLat: widget.destLat,
        destLng: widget.destLng,
      );
    });
  }

  String _friendlyError(Object err) {
    final s = err.toString();
    if (s.contains('stops') || s.contains('relation')) {
      return 'Données trajet pas encore prêtes. Réessaie dans un instant.';
    }
    if (s.contains('Failed host lookup') ||
        s.contains('SocketException') ||
        s.contains('Connection refused')) {
      return 'Impossible de joindre le serveur. Vérifie le Wi‑Fi et l’API.';
    }
    return 'Une erreur est survenue. Réessaie.';
  }

  IconData _modeIcon(String summary) {
    if (summary.contains('wororo')) return Icons.directions_bus_filled;
    if (summary.contains('gbaka')) return Icons.airport_shuttle;
    if (summary.contains('sotra')) return Icons.directions_transit;
    if (summary.contains('marche')) return Icons.directions_walk;
    return Icons.route;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JaiTheme.surface,
      appBar: AppBar(
        title: Text('Vers ${widget.destination}'),
      ),
      body: FutureBuilder<RoutesResponse>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, size: 48, color: JaiTheme.muted),
                  const SizedBox(height: 16),
                  Text(
                    _friendlyError(snap.error!),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(fontSize: 16, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _reload,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }
          final data = snap.data!;
          if (data.options.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.search_off, size: 48, color: JaiTheme.muted),
                  const SizedBox(height: 16),
                  Text(
                    data.note ?? 'Aucun trajet trouvé pour cette destination.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(fontSize: 16),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            itemCount: data.options.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final o = data.options[i];
              final isWarn = o.badge == 'à confirmer';
              final minutes = (o.durationS / 60).round();
              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(option: o),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isWarn ? const Color(0xFFFDE68A) : JaiTheme.line,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: JaiTheme.blue50,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            _modeIcon(o.summary),
                            color: JaiTheme.blue900,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                o.label,
                                style: GoogleFonts.dmSans(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                o.summary.replaceAll('_', ' '),
                                style: GoogleFonts.dmSans(
                                  color: JaiTheme.muted,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children: [
                                  _Chip(
                                    text: '~$minutes min',
                                    color: JaiTheme.blue50,
                                    fg: JaiTheme.blue900,
                                  ),
                                  _Chip(
                                    text: o.badge.isEmpty ? 'fiable' : o.badge,
                                    color: isWarn
                                        ? JaiTheme.warnBg
                                        : const Color(0xFFECFDF5),
                                    fg: isWarn
                                        ? JaiTheme.orange700
                                        : JaiTheme.green600,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: JaiTheme.muted),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, required this.color, required this.fg});

  final String text;
  final Color color;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          color: fg,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}
