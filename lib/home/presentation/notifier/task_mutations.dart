import 'package:osolutions_riverpod/home/presentation/notifier/task_mutation_messages.dart';
import 'package:osolutions_riverpod/home/presentation/notifier/task_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/helpers/constant.dart';
import '../../data/repositories/home_repo.dart';
part 'task_mutations.g.dart';




@riverpod
class TaskMutations extends _$TaskMutations {
  @override
  FutureOr build(int taskId) {
    return null;
  }

  Future<void> editeTask(dynamic data) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final updatedTask = await ref
          .read(taskRepositoryProvider)
          .updateTask(data, taskId);
      logger.i(updatedTask.toJson());
      ref.read(taskMutationsMessagesProvider.notifier).state = 'Task updated';
      ref.read(taskProvider.notifier).updateTask(updatedTask);
    });
  }


  Future<void> deleteTask(int index) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(taskRepositoryProvider).deleteTask(taskId);
      ref.read(taskMutationsMessagesProvider.notifier).state = 'Task deleted';
      ref.read(taskProvider.notifier).removeTask(index);
    });
  }





}
