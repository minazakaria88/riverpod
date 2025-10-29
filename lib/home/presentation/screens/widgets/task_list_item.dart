import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/task_model.dart';
import '../../notifier/task_mutations.dart';

class TaskWidgetItem extends ConsumerWidget {
  const TaskWidgetItem({
    super.key,
    required this.taskModel,
    required this.index,
  });
  final TaskModel taskModel;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(taskMutationsProvider(taskModel.id ?? -1));
    return Stack(
      children: [
        Card(
          margin: EdgeInsets.all(5),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Flexible(child: Text(taskModel.title ?? '')),
                  Spacer(),
                  Text(taskModel.completed.toString()),
                  Spacer(),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      ref
                          .read(
                            taskMutationsProvider(taskModel.id ?? -1).notifier,
                          )
                          .deleteTask(index);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        if (state.isLoading)
          Positioned.fill(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black26,
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}
