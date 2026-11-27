import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../api/client.dart';
import '../services/location_service.dart';
import '../theme.dart';
import '../widgets/brand_mark.dart';
import 'destination_map_screen.dart';
import 'routes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _destination = TextEditingController();
  final _destFocus = FocusNode();
  final _api = ApiClient();

  bool _loading = false;
  bool _suggestLoading = false;
  String? _error;
  String _originLabel = 'Ma position';
  DestinationPick? _mapPick;
  List<NearStop> _suggestions = [];
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _destFocus.addListener(() {
      if (!_destFocus.hasFocus) {
        // laisse un court délai pour pouvoir tapper une suggestion
        Future.delayed(const Duration(milliseconds: 180), () {
          if (mounted && !_destFocus.hasFocus) {
            setState(() => _suggestions = []);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _destination.dispose();
    _destFocus.dispose();
    super.dispose();
  }

  void _onDestinationChanged(String value) {
    if (_mapPick != null) {
      setState(() => _mapPick = null);
    }
    _debounce?.cancel();
    final q = value.trim();
    if (q.length < 2) {
      setState(() {
        _suggestions = [];
        _suggestLoading = false;
      });
      return;
    }
    setState(() => _suggestLoading = true);
    _debounce = Timer(const Duration(milliseconds: 280), () async {
      try {
        final stops = await _api.searchStops(q);
        if (!mounted) return;
        if (_destination.text.trim() != q) return;
        setState(() {
          _suggestions = stops;
          _suggestLoading = false;
        });
      } catch (_) {
        if (!mounted) return;
        setState(() {
          _suggestions = [];
          _suggestLoading = false;
        });
      }
    });
  }

  void _selectSuggestion(NearStop stop) {
    _debounce?.cancel();
    setState(() {
      _destination.text = stop.name;
      _destination.selection = TextSelection.collapsed(offset: stop.name.length);
      _suggestions = [];
      _mapPick = DestinationPick(
        lat: stop.lat ?? 0,
        lng: stop.lng ?? 0,
        label: stop.name,
      );
      _error = null;
    });
    _destFocus.unfocus();
    _search(
      mapPick: (stop.lat != null && stop.lng != null)
          ? DestinationPick(lat: stop.lat!, lng: stop.lng!, label: stop.name)
          : null,
    );
  }

  Future<bool> _askLocationSettings(String message) async {
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Localisation'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Paramètres'),
          ),
        ],
      ),
    );
    if (open == true) {
      await LocationService.openSettings();
    }
    return open == true;
  }

  Future<void> _search({DestinationPick? mapPick}) async {
    final text = _destination.text.trim();
    final pick = mapPick ?? _mapPick;
    if (text.isEmpty && pick == null) {
      setState(() => _error = 'Où vas-tu ? Écris ou choisis sur la carte.');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _suggestions = [];
    });

    final loc = await LocationService.getCurrent();
    if (!loc.ok) {
      setState(() {
        _loading = false;
        _error = loc.error;
      });
      if (loc.needsSettings && mounted) {
        await _askLocationSettings(loc.error ?? '');
      }
      return;
    }

    setState(() => _originLabel = 'Position actuelle');
    final pos = loc.position!;
    if (!mounted) return;

    final usePoint = pick != null && pick.lat != 0 && pick.lng != 0;

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RoutesScreen(
          lat: pos.latitude,
          lng: pos.longitude,
          destination: pick?.label ?? text,
          destLat: usePoint ? pick.lat : null,
          destLng: usePoint ? pick.lng : null,
        ),
      ),
    );
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _openMap() async {
    setState(() {
      _error = null;
      _suggestions = [];
    });
    double? lat;
    double? lng;
    final loc = await LocationService.getCurrent();
    if (loc.ok) {
      lat = loc.position!.latitude;
      lng = loc.position!.longitude;
      setState(() => _originLabel = 'Position actuelle');
    } else if (loc.needsSettings && mounted) {
      await _askLocationSettings(loc.error ?? '');
    }

    if (!mounted) return;
    final pick = await Navigator.of(context).push<DestinationPick>(
      MaterialPageRoute(
        builder: (_) => DestinationMapScreen(initialLat: lat, initialLng: lng),
      ),
    );
    if (pick == null) return;
    setState(() {
      _mapPick = pick;
      _destination.text = pick.label;
      _suggestions = [];
    });
    await _search(mapPick: pick);
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.35,
              child: Image.asset(
                'assets/images/splash_hero.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xCC0B3D91), Color(0xF20B1220)],
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  const BrandMark(size: 34, light: true),
                  const Spacer(),
                  IconButton(
                    onPressed: () async {
                      final loc = await LocationService.getCurrent();
                      if (!mounted) return;
                      if (loc.ok) {
                        setState(() {
                          _originLabel = 'Position actuelle';
                          _error = null;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Position mise à jour')),
                        );
                      } else {
                        setState(() => _error = loc.error);
                        if (loc.needsSettings) {
                          await _askLocationSettings(loc.error ?? '');
                        }
                      }
                    },
                    icon: const Icon(Icons.my_location, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(20, 18, 20, 18 + bottom),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: JaiTheme.line,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Où vas-tu ?',
                    style: GoogleFonts.dmSans(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _FieldTile(
                    icon: Icons.my_location,
                    iconBg: JaiTheme.blue50,
                    iconColor: JaiTheme.blue900,
                    title: 'Départ',
                    value: _originLabel,
                  ),
                  const SizedBox(height: 10),
                  Material(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF7ED),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.place_rounded,
                              color: Color(0xFFC2410C),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _destination,
                              focusNode: _destFocus,
                              textInputAction: TextInputAction.search,
                              onSubmitted: (_) => _search(),
                              onChanged: _onDestinationChanged,
                              decoration: InputDecoration(
                                isDense: true,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                filled: false,
                                hintText: 'Tape un quartier…',
                                hintStyle: GoogleFonts.dmSans(
                                  color: JaiTheme.muted,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          if (_suggestLoading)
                            const Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (_suggestions.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      constraints: const BoxConstraints(maxHeight: 220),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: JaiTheme.line),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: _suggestions.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1, color: JaiTheme.line),
                        itemBuilder: (context, i) {
                          final s = _suggestions[i];
                          return ListTile(
                            dense: true,
                            leading: const Icon(
                              Icons.location_on_outlined,
                              color: JaiTheme.blue900,
                            ),
                            title: Text(
                              s.name,
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'Disponible dans la zone',
                              style: GoogleFonts.dmSans(
                                color: JaiTheme.muted,
                                fontSize: 12,
                              ),
                            ),
                            onTap: () => _selectSuggestion(s),
                          );
                        },
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _loading ? null : _openMap,
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            foregroundColor: JaiTheme.blue900,
                            side: const BorderSide(color: JaiTheme.line),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.map_outlined, size: 20),
                          label: Text(
                            'Carte',
                            style: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: FilledButton(
                          onPressed: _loading ? null : () => _search(),
                          child: Text(_loading ? '…' : 'Voir les trajets'),
                        ),
                      ),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: GoogleFonts.dmSans(
                        color: const Color(0xFFBE123C),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldTile extends StatelessWidget {
  const _FieldTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    color: JaiTheme.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
