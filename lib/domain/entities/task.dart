class Task {
  final String name;
  final int id;
  final int? columnId;
  final int order;

  Task({
    required this.name,
    required this.id,
    required this.columnId,
    required this.order,
  });

  Task copyWith({String? name, int? id, int? columnId, int? order}) {
    return Task(
      name: name ?? this.name,
      id: id ?? this.id,
      columnId: columnId ?? this.columnId,
      order: order ?? this.order,
    );
  }
}
