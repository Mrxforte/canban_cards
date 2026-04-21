import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getCachedTasks();
  Future<void> cacheTasks(List<TaskModel> tasks);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  static const String cachedTasksKey = 'cached_tasks';

  @override
  Future<List<TaskModel>> getCachedTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(cachedTasksKey);
    if (jsonString != null) {
      final jsonList = json.decode(jsonString) as List;
      return jsonList.map((json) => TaskModel.fromJson(json)).toList();
    }
    return [];
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = tasks.map((task) => task.toJson()).toList();
    await prefs.setString(cachedTasksKey, json.encode(jsonList));
  }
}
