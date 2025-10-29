// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dark_light_mode.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LightOrDarkNotifier)
const lightOrDarkProvider = LightOrDarkNotifierProvider._();

final class LightOrDarkNotifierProvider
    extends $NotifierProvider<LightOrDarkNotifier, bool> {
  const LightOrDarkNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lightOrDarkProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lightOrDarkNotifierHash();

  @$internal
  @override
  LightOrDarkNotifier create() => LightOrDarkNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$lightOrDarkNotifierHash() =>
    r'632359284faff54690f584f38db62efe2d637451';

abstract class _$LightOrDarkNotifier extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
