class KpiModel {
  final String id;
  final String name;
  final double value;
  final String unit;

  KpiModel({
    required this.id,
    required this.name,
    required this.value,
    required this.unit,
  });

  factory KpiModel.fromDto(KpiDto dto) {
    return KpiModel(
      id: dto.id,
      name: dto.name,
      value: dto.value,
      unit: dto.unit,
    );
  }
}
