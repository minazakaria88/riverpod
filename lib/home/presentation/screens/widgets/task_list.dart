import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/home/presentation/notifier/task_mutation_messages.dart';
import 'package:osolutions_riverpod/home/presentation/notifier/task_mutations.dart';
import 'package:osolutions_riverpod/home/presentation/screens/widgets/task_list_item.dart';
import '../../../../core/api/failure.dart';
import '../../notifier/task_notifier.dart';

class TaskSListWidget extends ConsumerStatefulWidget {
  const TaskSListWidget({super.key});

  @override
  ConsumerState<TaskSListWidget> createState() => _TaskSListWidgetState();
}

class _TaskSListWidgetState extends ConsumerState<TaskSListWidget> {
  final _scrollController = ScrollController();

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      ref.read(taskProvider.notifier).loadMore();
    }
  }

  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final tasksList = ref.watch(taskProvider);
    final controller = ref.read(taskProvider.notifier);
    ref.listen(taskMutationsMessagesProvider, (previous, next) {
      if (next.isNotEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next),backgroundColor: Colors.pink,));
        ref.invalidate(taskMutationsMessagesProvider);
      }
    });

    return tasksList.when(
      data: (data) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ListView.builder(
            controller: _scrollController,
            itemCount: data.length + 1,
            itemBuilder: (context, index) => index == data.length
                ? controller.isLoadingMore
                      ? CircularProgressIndicator()
                      : SizedBox.shrink()
                : InkWell(
                    onTap: () {
                      ref
                          .read(
                            taskMutationsProvider(
                              data[index].id ?? -1,
                            ).notifier,
                          )
                          .editeTask({'completed': false});
                    },
                    child: TaskWidgetItem(taskModel: data[index],index: index),
                  ),
          ),
        );
      },
      error: (error, stackTrace) {
        final message = switch (error) {
          ApiException e => e.failure.message,
          _ => error.toString(),
        };
        return Text(message);
      },
      loading: () => Center(child: CircularProgressIndicator()),
    );
  }
}

