class RouteOption {
  RouteOption({
    required this.id,
    required this.label,
    required this.badge,
    required this.transfers,
    required this.durationS,
    required this.steps,
  });

  final String id;
  final String label;
  final String badge;
  final int transfers;
  final int durationS;
  final List<RouteStep> steps;

  factory RouteOption.fromJson(Map<String, dynamic> json) {
    return RouteOption(
      id: json['id']?.toString() ?? '',
      label: (json['label'] as String?) ?? 'Option',
      badge: (json['label_badge'] as String?) ?? '',
      transfers: (json['transfers'] as num?)?.toInt() ?? 0,
      durationS: (json['duration_s'] as num?)?.toInt() ?? 0,
      steps: ((json['steps'] as List?) ?? [])
          .map((e) => RouteStep.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }

  String get summary {
    final modes = steps.map((s) => s.mode).whereType<String>().join(' → ');
    return modes.isEmpty ? '$transfers correspondance(s)' : modes;
  }
}

class RouteStep {
  RouteStep({
    required this.index,
    required this.mode,
    this.from,
    this.to,
    this.fromLat,
    this.fromLng,
    this.toLat,
    this.toLng,
    this.line,
    this.headsign,
    this.cues,
    this.durationS,
  });

  final int index;
  final String mode;
  final String? from;
  final String? to;
  final double? fromLat;
  final double? fromLng;
  final double? toLat;
  final double? toLng;
  final String? line;
  final String? headsign;
  final String? cues;
  final int? durationS;

  factory RouteStep.fromJson(Map<String, dynamic> json) {
    double? d(dynamic v) => v == null ? null : (v as num).toDouble();
    return RouteStep(
      index: (json['index'] as num?)?.toInt() ?? 0,
      mode: (json['mode'] as String?) ?? '',
      from: json['from'] as String?,
      to: json['to'] as String?,
      fromLat: d(json['from_lat']),
      fromLng: d(json['from_lng']),
      toLat: d(json['to_lat']),
      toLng: d(json['to_lng']),
      line: json['line'] as String?,
      headsign: json['headsign'] as String?,
      cues: json['cues'] as String?,
      durationS: (json['duration_s'] as num?)?.toInt(),
    );
  }

  String get nowTitle {
    if (mode == 'marche') {
      return 'Marche vers ${to ?? 'la suite'}';
    }
    final dest = headsign ?? to ?? '';
    return 'Monte le $mode${dest.isEmpty ? '' : ' direction $dest'}';
  }
}

class RoutesResponse {
  RoutesResponse({
    required this.options,
    this.note,
    this.originName,
  });

  final List<RouteOption> options;
  final String? note;
  final String? originName;

  factory RoutesResponse.fromJson(Map<String, dynamic> json) {
    final raw = (json['options'] as List?) ?? [];
    return RoutesResponse(
      options: raw
          .map((e) => RouteOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      originName: (json['origin'] as Map?)?['name'] as String?,
    );
  }
}
