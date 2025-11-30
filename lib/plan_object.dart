class PlanObject {
  final double x;
  final double y;
  final double length;
  final double height;
  final String type;
  final String restrictions;

  PlanObject({
    required this.x,
    required this.y,
    required this.length,
    required this.height,
    required this.type,
    required this.restrictions,
  });

  factory PlanObject.fromJson(Map<String, dynamic> json) {
    return PlanObject(
      x: json["x"]?.toDouble() ?? 0.0,
      y: json["y"]?.toDouble() ?? 0.0,
      length: json["length"]?.toDouble() ?? 0.0,
      height: json["height"]?.toDouble() ?? 0.0,
      type: json["type"] ?? "unknown",
      restrictions: json["restrictions"] ?? "ok",
    );
  }
}

class PlanResponse {
  final List<PlanObject> objects;

  PlanResponse({required this.objects});

  factory PlanResponse.fromJson(Map<String, dynamic> json) {
    return PlanResponse(
      objects: (json["objects"] as List)
          .map((e) => PlanObject.fromJson(e))
          .toList(),
    );
  }
}
