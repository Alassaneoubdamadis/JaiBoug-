import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/route_models.dart';

export '../models/route_models.dart';

/// Android émulateur → 10.0.2.2 ; device réel → IP LAN du PC.
const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:3000',
);

class NearStop {
  NearStop({required this.id, required this.name, this.lat, this.lng});

  final String id;
  final String name;
  final double? lat;
  final double? lng;

  factory NearStop.fromJson(Map<String, dynamic> json) {
    return NearStop(
      id: json['id']?.toString() ?? '',
      name: (json['name'] as String?) ?? 'Arrêt',
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );
  }
}

class ApiClient {
  Future<RoutesResponse> fetchRoutes({
    required double lat,
    required double lng,
    String? destination,
    double? destLat,
    double? destLng,
  }) async {
    final uri = Uri.parse('$apiBaseUrl/routes');
    final body = <String, dynamic>{
      'lat': lat,
      'lng': lng,
    };
    if (destination != null && destination.trim().isNotEmpty) {
      body['destination'] = destination.trim();
    }
    if (destLat != null && destLng != null) {
      body['destLat'] = destLat;
      body['destLng'] = destLng;
    }

    final res = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 20));

    if (res.statusCode >= 400) {
      throw Exception('API ${res.statusCode}: ${res.body}');
    }
    return RoutesResponse.fromJson(
      jsonDecode(res.body) as Map<String, dynamic>,
    );
  }

  Future<NearStop?> nearestStop({
    required double lat,
    required double lng,
  }) async {
    final uri = Uri.parse('$apiBaseUrl/stops/near').replace(
      queryParameters: {
        'lat': lat.toString(),
        'lng': lng.toString(),
      },
    );
    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    if (res.statusCode >= 400) {
      throw Exception('API ${res.statusCode}: ${res.body}');
    }
    final json = jsonDecode(res.body) as Map<String, dynamic>;
    final stop = json['stop'];
    if (stop is! Map) return null;
    return NearStop.fromJson(Map<String, dynamic>.from(stop));
  }

  Future<List<NearStop>> searchStops(String query) async {
    final q = query.trim();
    if (q.isEmpty) return [];
    final uri = Uri.parse('$apiBaseUrl/stops/search').replace(
      queryParameters: {'q': q},
    );
    final res = await http.get(uri).timeout(const Duration(seconds: 12));
    if (res.statusCode >= 400) {
      throw Exception('API ${res.statusCode}: ${res.body}');
    }
    final json = jsonDecode(res.body) as Map<String, dynamic>;
    final raw = (json['stops'] as List?) ?? [];
    return raw
        .whereType<Map>()
        .map((e) => NearStop.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
