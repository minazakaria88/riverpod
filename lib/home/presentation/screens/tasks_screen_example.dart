import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/home/presentation/notifier/task_notifier.dart';

/// Example: How to use TaskNotifier with pagination
class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Listen to scroll events for pagination
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Check if user scrolled to bottom (80% threshold)
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      // Load more tasks
      ref.read(taskProvider.notifier).loadMore();
    }
  }

  Future<void> _onRefresh() async {
    await ref.read(taskProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final tasksState = ref.watch(taskProvider);
    final notifier = ref.read(taskProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          // Category filter example
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Show category filter dialog
              _showCategoryFilter();
            },
          ),
        ],
      ),
      body: tasksState.when(
        data: (tasks) {
          if (tasks.isEmpty) {
            return const Center(
              child: Text('No tasks found'),
            );
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView.builder(
              controller: _scrollController,
              itemCount: tasks.length + (notifier.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                // Show loading indicator at the bottom
                if (index == tasks.length) {
                  if (notifier.isLoadingMore) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  } else if (!notifier.hasMore) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: Text(
                          'No more tasks',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }

                // Show task item
                final task = tasks[index];
                return ListTile(
                  title: Text(task.title ?? 'No title'),
                  subtitle: Text(task.description ?? 'No description'),
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  trailing: Checkbox(
                    value: task.completed ?? false,
                    onChanged: (value) {
                      // Handle task completion
                    },
                  ),
                );
              },
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: ${error.toString()}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _onRefresh,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _showCategoryFilter() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter by Category'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('All Categories'),
              onTap: () {
                ref.read(categoryIdProvider.notifier).state = -1;
                // Reset pagination when category changes
                ref.read(taskProvider.notifier).refresh();
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Category 1'),
              onTap: () {
                ref.read(categoryIdProvider.notifier).state = 1;
                // Reset pagination when category changes
                ref.read(taskProvider.notifier).refresh();
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Category 2'),
              onTap: () {
                ref.read(categoryIdProvider.notifier).state = 2;
                // Reset pagination when category changes
                ref.read(taskProvider.notifier).refresh();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

