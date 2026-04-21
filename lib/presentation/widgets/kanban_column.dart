import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../domain/entities/task.dart';
import 'task_card.dart';

class KanbanColumn extends StatelessWidget {
  final String title;
  final List<Task> tasks;
  final int? columnId;
  final Function(int, int?, int) onTaskMoved;

  const KanbanColumn({
    super.key,
    required this.title,
    required this.tasks,
    required this.columnId,
    required this.onTaskMoved,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.columnWidth,
      margin: const EdgeInsets.all(AppSizes.paddingSmall),
      child: Column(
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: AppSizes.paddingSmall),
          Expanded(
            child: DragTarget<Task>(
              onAcceptWithDetails: (details) {
                final task = details.data;
                // Calculate new order
                int newOrder = tasks.length;
                onTaskMoved(task.id, columnId, newOrder);
              },
              builder: (context, candidateData, rejectedData) {
                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return Draggable<Task>(
                      data: task,
                      feedback: Material(child: TaskCard(task: task)),
                      childWhenDragging: Opacity(
                        opacity: 0.5,
                        child: TaskCard(task: task),
                      ),
                      child: TaskCard(task: task),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
