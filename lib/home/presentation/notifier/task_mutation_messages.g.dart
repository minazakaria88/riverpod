// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_mutation_messages.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TaskMutationsMessages)
const taskMutationsMessagesProvider = TaskMutationsMessagesProvider._();

final class TaskMutationsMessagesProvider
    extends $NotifierProvider<TaskMutationsMessages, String> {
  const TaskMutationsMessagesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskMutationsMessagesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskMutationsMessagesHash();

  @$internal
  @override
  TaskMutationsMessages create() => TaskMutationsMessages();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$taskMutationsMessagesHash() =>
    r'1e80fb83ece9b5b8ed09297d24139a4e42f66f4b';

abstract class _$TaskMutationsMessages extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
