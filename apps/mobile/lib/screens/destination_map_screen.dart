import 'dart:math' show Point;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../api/client.dart';
import '../config/map_style.dart';
import '../services/location_service.dart';
import '../theme.dart';

class DestinationPick {
  DestinationPick({
    required this.lat,
    required this.lng,
    required this.label,
  });

  final double lat;
  final double lng;
  final String label;
}

class DestinationMapScreen extends StatefulWidget {
  const DestinationMapScreen({super.key, this.initialLat, this.initialLng});

  final double? initialLat;
  final double? initialLng;

  @override
  State<DestinationMapScreen> createState() => _DestinationMapScreenState();
}

class _DestinationMapScreenState extends State<DestinationMapScreen> {
  MapLibreMapController? _map;
  LatLng? _picked;
  String? _label;
  bool _resolving = false;
  String? _error;
  Circle? _marker;

  @override
  void initState() {
    super.initState();
    if (widget.initialLat != null && widget.initialLng != null) {
      _picked = LatLng(widget.initialLat!, widget.initialLng!);
    }
  }

  Future<void> _goToMyLocation() async {
    setState(() => _error = null);
    final result = await LocationService.getCurrent();
    if (!result.ok) {
      setState(() => _error = result.error);
      if (result.needsSettings && mounted) {
        final open = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Localisation'),
            content: Text(result.error ?? ''),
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
      }
      return;
    }
    final pos = result.position!;
    final target = LatLng(pos.latitude, pos.longitude);
    await _map?.animateCamera(CameraUpdate.newLatLngZoom(target, 14));
  }

  Future<void> _onMapClick(Point<double> point, LatLng coordinates) async {
    setState(() {
      _picked = coordinates;
      _resolving = true;
      _error = null;
      _label = null;
    });
    await _upsertMarker(coordinates);
    try {
      final near = await ApiClient().nearestStop(
        lat: coordinates.latitude,
        lng: coordinates.longitude,
      );
      setState(() {
        _label = near?.name ?? 'Point sur la carte';
        _resolving = false;
      });
    } catch (_) {
      setState(() {
        _label = 'Point sur la carte';
        _resolving = false;
      });
    }
  }

  Future<void> _upsertMarker(LatLng coordinates) async {
    final controller = _map;
    if (controller == null) return;
    if (_marker != null) {
      await controller.removeCircle(_marker!);
      _marker = null;
    }
    _marker = await controller.addCircle(
      CircleOptions(
        geometry: coordinates,
        circleRadius: 10,
        circleColor: '#0B3D91',
        circleStrokeWidth: 3,
        circleStrokeColor: '#FFFFFF',
      ),
    );
  }

  void _confirm() {
    final picked = _picked;
    if (picked == null) return;
    Navigator.of(context).pop(
      DestinationPick(
        lat: picked.latitude,
        lng: picked.longitude,
        label: _label ?? 'Point sur la carte',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final center = _picked ??
        LatLng(
          widget.initialLat ?? kAbidjanLat,
          widget.initialLng ?? kAbidjanLng,
        );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choisir sur la carte'),
        actions: [
          IconButton(
            tooltip: 'Ma position',
            onPressed: _goToMyLocation,
            icon: const Icon(Icons.my_location),
          ),
        ],
      ),
      body: Stack(
        children: [
          MapLibreMap(
            styleString: kMapStyleUrl,
            initialCameraPosition: CameraPosition(target: center, zoom: 13),
            myLocationEnabled: true,
            myLocationTrackingMode: MyLocationTrackingMode.trackingGps,
            trackCameraPosition: true,
            onMapCreated: (c) => _map = c,
            onMapClick: _onMapClick,
            onStyleLoadedCallback: () async {
              if (_picked != null) await _upsertMarker(_picked!);
            },
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 12,
            child: Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Zoome, touche un lieu à Abidjan : on place ta destination.',
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.w600,
                    color: JaiTheme.ink,
                  ),
                ),
              ),
            ),
          ),
          if (_error != null)
            Positioned(
              left: 16,
              right: 16,
              top: 72,
              child: Material(
                color: const Color(0xFFFFF1F2),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _error!,
                    style: GoogleFonts.dmSans(
                      color: const Color(0xFFBE123C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 24,
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_picked != null)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Text(
                        _resolving
                            ? 'Recherche de l’arrêt le plus proche…'
                            : (_label ?? 'Point choisi'),
                        style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                      ),
                    ),
                  FilledButton(
                    onPressed: _picked == null || _resolving ? null : _confirm,
                    child: const Text('Utiliser ce point'),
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
