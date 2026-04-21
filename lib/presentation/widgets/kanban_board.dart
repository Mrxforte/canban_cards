import 'package:flutter/material.dart';
import '../viewmodels/kanban_view_model.dart';
import 'kanban_column.dart';

class KanbanBoard extends StatelessWidget {
  final KanbanViewModel viewModel;

  const KanbanBoard({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final tasksByColumn = viewModel.getTasksByColumn();

    return ListView(
      scrollDirection: Axis.horizontal,
      children: tasksByColumn.entries.map((entry) {
        final columnId = entry.key;
        final tasks = entry.value;
        final title = 'Column ${columnId ?? 'Unassigned'}';
        return KanbanColumn(
          title: title,
          tasks: tasks,
          columnId: columnId,
          onTaskMoved: viewModel.moveTask,
        );
      }).toList(),
    );
  }
}
