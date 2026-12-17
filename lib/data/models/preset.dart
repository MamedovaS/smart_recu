/// Saved fan speed of the recuperator, e.g. "Night" - 20 %.
class Preset {
  const Preset({required this.id, required this.name, required this.speed});

  factory Preset.fromJson(Map<String, dynamic> json) {
    return Preset(
      id: json['id'].toString(),
      name: json['name'] as String,
      speed: (json['speed'] as num).toInt(),
    );
  }

  final String id;
  final String name;
  final int speed;

  Preset copyWith({String? name, int? speed}) {
    return Preset(id: id, name: name ?? this.name, speed: speed ?? this.speed);
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'speed': speed,
      };
}
