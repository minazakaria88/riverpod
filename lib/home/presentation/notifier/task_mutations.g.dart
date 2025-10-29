// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_mutations.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TaskMutations)
const taskMutationsProvider = TaskMutationsFamily._();

final class TaskMutationsProvider
    extends $AsyncNotifierProvider<TaskMutations, dynamic> {
  const TaskMutationsProvider._({
    required TaskMutationsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'taskMutationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$taskMutationsHash();

  @override
  String toString() {
    return r'taskMutationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TaskMutations create() => TaskMutations();

  @override
  bool operator ==(Object other) {
    return other is TaskMutationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$taskMutationsHash() => r'7f5a816c148e96a1c7f6357afd10cc657e5d5f55';

final class TaskMutationsFamily extends $Family
    with
        $ClassFamilyOverride<
          TaskMutations,
          AsyncValue<dynamic>,
          dynamic,
          FutureOr<dynamic>,
          int
        > {
  const TaskMutationsFamily._()
    : super(
        retry: null,
        name: r'taskMutationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TaskMutationsProvider call(int taskId) =>
      TaskMutationsProvider._(argument: taskId, from: this);

  @override
  String toString() => r'taskMutationsProvider';
}

abstract class _$TaskMutations extends $AsyncNotifier<dynamic> {
  late final _$args = ref.$arg as int;
  int get taskId => _$args;

  FutureOr<dynamic> build(int taskId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<dynamic>, dynamic>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<dynamic>, dynamic>,
              AsyncValue<dynamic>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
