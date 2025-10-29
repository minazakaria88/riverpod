import 'package:flutter_riverpod/legacy.dart';
import 'package:osolutions_riverpod/home/data/repositories/home_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/task_model.dart';
part 'task_notifier.g.dart';

@riverpod
class TaskNotifier extends _$TaskNotifier {
  int _offset = 0;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  @override
  Future<List<TaskModel>> build() async {
    _offset = 0;
    _hasMore = true;
    _isLoadingMore = false;
    final homeRepo = ref.read(taskRepositoryProvider);
    final categoryId = ref.watch(categoryIdProvider);
    final tasks = await homeRepo.getTasks({
      'limit': '20',
      'offset': '$_offset',
      if (categoryId != -1) 'category_id': 'eq.$categoryId',
    });

    if (tasks.length < 20) {
      _hasMore = false;
    }

    return tasks;
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore || state.isLoading) {
      return;
    }

    if (state.hasError) {
      return;
    }

    try {
      _isLoadingMore = true;
      _offset += 20;

      final homeRepo = ref.read(taskRepositoryProvider);
      final categoryId = ref.watch(categoryIdProvider);

      final newTasks = await homeRepo.getTasks({
        'limit': '20',
        'offset': '$_offset',
        if (categoryId != -1) 'category_id': 'eq.$categoryId',
      });
      if (newTasks.isEmpty || newTasks.length < 20) {
        _hasMore = false;
      }
      state.whenData((currentTasks) {
        state = AsyncValue.data([...currentTasks, ...newTasks]);
      });
    } catch (e) {
      _offset -= 20;
    } finally {
      _isLoadingMore = false;
    }
  }

  bool get hasMore => _hasMore;

  bool get isLoadingMore => _isLoadingMore;

  Future<void> refresh() async {
    _offset = 0;
    _hasMore = true;
    _isLoadingMore = false;
    ref.invalidateSelf();
  }

  void updateTask(TaskModel model)  {
    final updatedTask = state.whenData((tasks) {
      return tasks.map((task) {
        if (task.id == model.id) {
          return model;
        }
        return task;
      }).toList();
    });
    state = updatedTask;
  }


  void removeTask(int index)  {
    final updatedTask = List<TaskModel>.from(state.value!);
    updatedTask.removeAt(index);
   state = AsyncValue.data(updatedTask);
  }


}

final categoryIdProvider = StateProvider<int>((ref) => -1);
