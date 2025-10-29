// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CartNotifier)
const cartProvider = CartNotifierProvider._();

final class CartNotifierProvider
    extends $NotifierProvider<CartNotifier, List<CartModel>> {
  const CartNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartNotifierHash();

  @$internal
  @override
  CartNotifier create() => CartNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<CartModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<CartModel>>(value),
    );
  }
}

String _$cartNotifierHash() => r'407fbc38f57e6a5b9f2b7c6b73d6aa8c794e4af2';

abstract class _$CartNotifier extends $Notifier<List<CartModel>> {
  List<CartModel> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<CartModel>, List<CartModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<CartModel>, List<CartModel>>,
              List<CartModel>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
