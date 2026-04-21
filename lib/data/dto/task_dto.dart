class TaskDto {
  final String name;
  final int indicatorToMoId;
  final int? parentId;
  final int order;

  TaskDto({
    required this.name,
    required this.indicatorToMoId,
    required this.parentId,
    required this.order,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) {
    return TaskDto(
      name: json['name'],
      indicatorToMoId: json['indicator_to_mo_id'],
      parentId: json['parent_id'],
      order: json['order'],
    );
  }
}
