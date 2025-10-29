import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/failure.dart';
import '../../notifier/category_notifier.dart';
import '../../notifier/task_notifier.dart';

class CategoriesListWidget extends ConsumerStatefulWidget {
  const CategoriesListWidget({super.key});

  @override
  ConsumerState<CategoriesListWidget> createState() =>
      _CategoriesListWidgetState();
}

class _CategoriesListWidgetState extends ConsumerState<CategoriesListWidget> {
  final _categoriesScrollController = ScrollController();

  void _onScroll() {
    if (_categoriesScrollController.position.pixels >=
        _categoriesScrollController.position.maxScrollExtent) {
      ref.read(categoryProvider.notifier).loadMore();
    }
  }

  @override
  void initState() {
    _categoriesScrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final categoriesList = ref.watch(categoryProvider);
    ref.listen(categoryProvider, (previous, next) {
      next.when(
        data: (data) {},
        error: (error, stackTrace) {
          final message = switch (error) {
            ApiException e => e.failure.message,
            _ => error.toString(),
          };
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
        },
        loading: () {},
      );
    });
    return SizedBox(
      height: 200,
      child: categoriesList.when(
        data: (data) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              controller: _categoriesScrollController,
              scrollDirection: Axis.horizontal,
              itemCount: data.length,
              itemBuilder: (context, index) => InkWell(
                onTap: () {
                  ref.read(categoryIdProvider.notifier).state = data[index].id!;
                  // ref.read(taskProvider.notifier).refresh();
                },
                child: Container(
                  margin: EdgeInsets.all(5),
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Color(
                      int.parse('0xFF${data[index].color?.substring(1) ?? ''}'),
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      data[index].name ?? '',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        error: (error, stackTrace) => Container(
          height: 100,
          width: 100,
          color: Colors.red,
          child: Text(error.toString()),
        ),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}