import '../../core/errors/failures.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart' as domain_repo;
import '../datasources/task_local_data_source.dart';
import '../datasources/task_remote_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements domain_repo.TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<List<Task>> getTasks() async {
    try {
      final dtos = await remoteDataSource.fetchTasks();
      final models = dtos.map((dto) => TaskModel.fromDto(dto)).toList();
      final tasks = models
          .map(
            (model) => Task(
              name: model.name,
              id: model.id,
              columnId: model.columnId,
              order: model.order,
            ),
          )
          .toList();
      await localDataSource.cacheTasks(models);
      return tasks;
    } on Failure {
      final models = await localDataSource.getCachedTasks();
      return models
          .map(
            (model) => Task(
              name: model.name,
              id: model.id,
              columnId: model.columnId,
              order: model.order,
            ),
          )
          .toList();
    }
  }

  @override
  Future<void> updateTaskField(
    int taskId,
    String fieldName,
    dynamic fieldValue,
  ) async {
    await remoteDataSource.updateTaskField(taskId, fieldName, fieldValue);
  }
}
