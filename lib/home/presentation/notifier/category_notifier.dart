import 'package:osolutions_riverpod/home/data/repositories/home_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/helpers/constant.dart';
import '../../data/models/category_model.dart';
part 'category_notifier.g.dart';

@riverpod
class CategoryNotifier extends _$CategoryNotifier {
  int _offset = 0;

  @override
  Future<List<CategoryModel>> build() async {
    final homeRepo = ref.watch(taskRepositoryProvider);
    final categories = await homeRepo.getCategories({
      'limit': '20',
      'offset': '$_offset',
    });
    logger.i(categories.length);
    return categories;
  }

  Future<void> loadMore() async {
    _offset += 20;
    final homeRepo = ref.read(taskRepositoryProvider);
    logger.i(_offset);
    final newCategories = await homeRepo.getCategories({
      'limit': '20',
      'offset': '$_offset',
    });
    state.whenData((currentCategories) {
      state = AsyncValue.data([...currentCategories, ...newCategories]);
    });
  }
}
