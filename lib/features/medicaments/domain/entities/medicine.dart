class Medicine {
  final String id;
  final String name;
  final String dose;
  final String time;
  final String frequency;
  final DateTime createdAt;
  bool taken;

  Medicine({
    required this.id,
    required this.name,
    required this.dose,
    required this.time,
    required this.frequency,
    required this.createdAt,
    this.taken = false,
  });

  // Convertir a JSON para persistencia
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dose': dose,
      'time': time,
      'frequency': frequency,
      'createdAt': createdAt.toIso8601String(),
      'taken': taken,
    };
  }

  // Crear desde JSON
  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['id'] as String,
      name: json['name'] as String,
      dose: json['dose'] as String,
      time: json['time'] as String,
      frequency: json['frequency'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      taken: json['taken'] as bool? ?? false,
    );
  }

  // CopyWith para inmutabilidad
  Medicine copyWith({
    String? id,
    String? name,
    String? dose,
    String? time,
    String? frequency,
    DateTime? createdAt,
    bool? taken,
  }) {
    return Medicine(
      id: id ?? this.id,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      time: time ?? this.time,
      frequency: frequency ?? this.frequency,
      createdAt: createdAt ?? this.createdAt,
      taken: taken ?? this.taken,
    );
  }
}
