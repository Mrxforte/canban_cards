class KpiDto {
  final String id;
  final String name;
  final double value;
  final String unit;

  KpiDto({
    required this.id,
    required this.name,
    required this.value,
    required this.unit,
  });

  factory KpiDto.fromJson(Map<String, dynamic> json) {
    return KpiDto(
      id: json['id'],
      name: json['name'],
      value: json['value'].toDouble(),
      unit: json['unit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'value': value, 'unit': unit};
  }
}
