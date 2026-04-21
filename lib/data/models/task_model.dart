import '../dto/task_dto.dart';

class TaskModel {
  final String name;
  final int id;
  final int? columnId;
  final int order;

  TaskModel({
    required this.name,
    required this.id,
    required this.columnId,
    required this.order,
  });

  factory TaskModel.fromDto(TaskDto dto) {
    return TaskModel(
      name: dto.name,
      id: dto.indicatorToMoId,
      columnId: dto.parentId,
      order: dto.order,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'id': id, 'columnId': columnId, 'order': order};
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      name: json['name'],
      id: json['id'],
      columnId: json['columnId'],
      order: json['order'],
    );
  }
}
