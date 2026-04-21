import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../domain/entities/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(AppSizes.paddingSmall),
      child: Container(
        height: AppSizes.cardHeight,
        padding: const EdgeInsets.all(AppSizes.paddingMedium),
        child: Text(task.name, style: Theme.of(context).textTheme.bodyLarge),
      ),
    );
  }
}
