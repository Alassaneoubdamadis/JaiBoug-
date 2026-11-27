import 'package:geolocator/geolocator.dart';

class LocationResult {
  LocationResult._({this.position, this.error, this.needsSettings = false});

  factory LocationResult.ok(Position position) =>
      LocationResult._(position: position);

  factory LocationResult.fail(String error, {bool needsSettings = false}) =>
      LocationResult._(error: error, needsSettings: needsSettings);

  final Position? position;
  final String? error;
  final bool needsSettings;

  bool get ok => position != null;
}

class LocationService {
  /// Demande / vérifie GPS + permission, puis renvoie la position.
  static Future<LocationResult> getCurrent() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return LocationResult.fail(
        'Le GPS est désactivé. Active la localisation dans les réglages du téléphone.',
        needsSettings: true,
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      return LocationResult.fail(
        'Permission refusée. Autorise la localisation pour JaiBougé.',
      );
    }

    if (permission == LocationPermission.deniedForever) {
      return LocationResult.fail(
        'Localisation bloquée. Ouvre les paramètres de l’app et autorise la position.',
        needsSettings: true,
      );
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );
      return LocationResult.ok(position);
    } catch (_) {
      return LocationResult.fail(
        'Impossible d’obtenir ta position. Vérifie le GPS et réessaie.',
      );
    }
  }

  static Future<void> openSettings() => Geolocator.openAppSettings();

  static Future<void> openLocationSettings() =>
      Geolocator.openLocationSettings();
}
