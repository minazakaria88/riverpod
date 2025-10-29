// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_images_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UploadImagesNotifier)
const uploadImagesProvider = UploadImagesNotifierProvider._();

final class UploadImagesNotifierProvider
    extends $AsyncNotifierProvider<UploadImagesNotifier, UploadImagesState> {
  const UploadImagesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uploadImagesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uploadImagesNotifierHash();

  @$internal
  @override
  UploadImagesNotifier create() => UploadImagesNotifier();
}

String _$uploadImagesNotifierHash() =>
    r'45d2e538c2c72051b90bbe941ec78f95a46ed82b';

abstract class _$UploadImagesNotifier
    extends $AsyncNotifier<UploadImagesState> {
  FutureOr<UploadImagesState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<UploadImagesState>, UploadImagesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<UploadImagesState>, UploadImagesState>,
              AsyncValue<UploadImagesState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
