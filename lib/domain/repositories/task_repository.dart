import '../entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasks();
  Future<void> updateTaskField(
    int taskId,
    String fieldName,
    dynamic fieldValue,
  );
}
