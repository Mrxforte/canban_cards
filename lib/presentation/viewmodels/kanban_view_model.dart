import 'package:flutter/material.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/update_task_field.dart';
import '../../core/errors/failures.dart';

class KanbanViewModel extends ChangeNotifier {
  final GetTasks getTasks;
  final UpdateTaskField updateTaskField;

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  KanbanViewModel(this.getTasks, this.updateTaskField);

  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await getTasks();
    } on Failure catch (f) {
      _error = f.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> moveTask(int taskId, int? newColumnId, int newOrder) async {
    final taskIndex = _tasks.indexWhere((t) => t.id == taskId);
    if (taskIndex == -1) return;

    final oldTask = _tasks[taskIndex];
    final updatedTask = oldTask.copyWith(
      columnId: newColumnId,
      order: newOrder,
    );

    // Optimistic update
    _tasks[taskIndex] = updatedTask;
    notifyListeners();

    try {
      if (newColumnId != oldTask.columnId) {
        await updateTaskField(taskId, 'parent_id', newColumnId);
      }
      await updateTaskField(taskId, 'order', newOrder);
    } catch (e) {
      // Rollback
      _tasks[taskIndex] = oldTask;
      _error = 'Failed to save changes';
      notifyListeners();
    }
  }

  Map<int?, List<Task>> getTasksByColumn() {
    final map = <int?, List<Task>>{};
    for (final task in _tasks) {
      map.putIfAbsent(task.columnId, () => []).add(task);
    }
    // Sort by order
    map.forEach((key, value) {
      value.sort((a, b) => a.order.compareTo(b.order));
    });
    return map;
  }
}
