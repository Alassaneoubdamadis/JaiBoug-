import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../config/map_style.dart';
import '../models/route_models.dart';
import '../theme.dart';
import 'arrived_screen.dart';

/// Seuils alertes descente (D40) — mètres.
const double _approachMeters = 400;
const double _nowMeters = 90;

class GuidanceScreen extends StatefulWidget {
  const GuidanceScreen({super.key, required this.option});

  final RouteOption option;

  @override
  State<GuidanceScreen> createState() => _GuidanceScreenState();
}

class _GuidanceScreenState extends State<GuidanceScreen> {
  MapLibreMapController? _map;
  StreamSubscription<Position>? _posSub;
  int _stepIndex = 0;
  bool _approachShown = false;
  bool _nowShown = false;
  Position? _position;

  RouteStep get _step => widget.option.steps[_stepIndex];

  @override
  void initState() {
    super.initState();
    _startGps();
  }

  @override
  void dispose() {
    _posSub?.cancel();
    super.dispose();
  }

  Future<void> _startGps() async {
    _posSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 15,
      ),
    ).listen((pos) {
      _position = pos;
      _map?.animateCamera(
        CameraUpdate.newLatLng(LatLng(pos.latitude, pos.longitude)),
      );
      _checkAlerts(pos);
      if (mounted) setState(() {});
    });
  }

  void _checkAlerts(Position pos) {
    final toLat = _step.toLat;
    final toLng = _step.toLng;
    if (toLat == null || toLng == null) return;
    if (_step.mode == 'marche') return;

    final dist = _haversineM(pos.latitude, pos.longitude, toLat, toLng);

    if (!_approachShown && dist <= _approachMeters && dist > _nowMeters) {
      _approachShown = true;
      if (mounted) setState(() {});
    }
    if (!_nowShown && dist <= _nowMeters) {
      _nowShown = true;
      _approachShown = false;
      if (mounted) setState(() {});
    }
  }

  void _nextStep() {
    if (_stepIndex >= widget.option.steps.length - 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const ArrivedScreen()),
      );
      return;
    }
    setState(() {
      _stepIndex += 1;
      _approachShown = false;
      _nowShown = false;
    });
    final lat = _step.fromLat ?? _position?.latitude;
    final lng = _step.fromLng ?? _position?.longitude;
    if (lat != null && lng != null) {
      _map?.animateCamera(CameraUpdate.newLatLngZoom(LatLng(lat, lng), 14));
    }
  }

  Future<void> _onStyleLoaded() async {
    final controller = _map;
    if (controller == null) return;
    final steps = widget.option.steps;
    for (final s in steps) {
      if (s.toLat != null && s.toLng != null) {
        await controller.addCircle(
          CircleOptions(
            geometry: LatLng(s.toLat!, s.toLng!),
            circleRadius: 8,
            circleColor: '#0B3D91',
            circleOpacity: 0.9,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.option.steps.length;
    final progress = (_stepIndex + 1) / total;
    final centerLat =
        _position?.latitude ?? _step.fromLat ?? _step.toLat ?? kAbidjanLat;
    final centerLng =
        _position?.longitude ?? _step.fromLng ?? _step.toLng ?? kAbidjanLng;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              SafeArea(
                bottom: false,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(Icons.close),
                      ),
                      Text(
                        'Étape ${_stepIndex + 1}/$total',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              LinearProgressIndicator(
                value: progress,
                color: JaiTheme.blue700,
                backgroundColor: const Color(0xFFE2E8F0),
              ),
              Expanded(
                flex: 5,
                child: MapLibreMap(
                  styleString: kMapStyleUrl,
                  initialCameraPosition: CameraPosition(
                    target: LatLng(centerLat, centerLng),
                    zoom: 14,
                  ),
                  myLocationEnabled: true,
                  myLocationTrackingMode: MyLocationTrackingMode.trackingGps,
                  onMapCreated: (c) => _map = c,
                  onStyleLoadedCallback: _onStyleLoaded,
                ),
              ),
              Expanded(
                flex: 4,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'MAINTENANT',
                        style: TextStyle(
                          color: JaiTheme.blue700,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _step.nowTitle,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                      if (_step.cues != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Indices : ${_step.cues}',
                          style: const TextStyle(color: JaiTheme.muted),
                        ),
                      ],
                      const Spacer(),
                      if (_stepIndex < total - 1)
                        Text(
                          'Prochaine : ${_nextPreview()}',
                          style: const TextStyle(color: JaiTheme.muted),
                        ),
                      const SizedBox(height: 10),
                      FilledButton(
                        onPressed: _nextStep,
                        child: Text(
                          _stepIndex < total - 1
                              ? 'Étape suivante'
                              : 'J’arrive',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_approachShown && !_nowShown)
            Positioned(
              top: MediaQuery.of(context).padding.top + 56,
              left: 12,
              right: 12,
              child: Material(
                color: const Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(10),
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Approche — prépare-toi à descendre',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          if (_nowShown)
            Positioned.fill(
              child: Material(
                color: const Color(0xF0C2410C),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'C’est maintenant',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Descends ici',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: JaiTheme.orange700,
                        ),
                        onPressed: () {
                          setState(() => _nowShown = false);
                          _nextStep();
                        },
                        child: const Text('OK — suite'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _nextPreview() {
    final n = widget.option.steps[_stepIndex + 1];
    return n.mode == 'marche'
        ? 'marche vers ${n.to ?? ''}'
        : 'descendre à ${_step.to ?? n.to ?? ''}';
  }
}

double _haversineM(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371000.0;
  final p1 = lat1 * math.pi / 180;
  final p2 = lat2 * math.pi / 180;
  final dp = (lat2 - lat1) * math.pi / 180;
  final dl = (lon2 - lon1) * math.pi / 180;
  final a = math.sin(dp / 2) * math.sin(dp / 2) +
      math.cos(p1) * math.cos(p2) * math.sin(dl / 2) * math.sin(dl / 2);
  return 2 * r * math.atan2(math.sqrt(a), math.sqrt(1 - a));
}
