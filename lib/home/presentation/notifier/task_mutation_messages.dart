import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'task_mutation_messages.g.dart';

@riverpod
class TaskMutationsMessages extends _$TaskMutationsMessages {
  @override
  String build() {
    return '';
  }


  void message(String message) {
    state = message;
  }

}