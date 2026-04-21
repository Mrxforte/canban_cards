import '../repositories/task_repository.dart';

class UpdateTaskField {
  final TaskRepository repository;

  UpdateTaskField(this.repository);

  Future<void> call(int taskId, String fieldName, dynamic fieldValue) async {
    await repository.updateTaskField(taskId, fieldName, fieldValue);
  }
}
