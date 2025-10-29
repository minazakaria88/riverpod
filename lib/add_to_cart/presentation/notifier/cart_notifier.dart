import 'package:flutter_riverpod/legacy.dart';
import 'package:osolutions_riverpod/add_to_cart/models/cart_model.dart';
import 'package:osolutions_riverpod/core/helpers/constant.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'cart_notifier.g.dart';

@Riverpod(keepAlive: true)
class CartNotifier extends _$CartNotifier {
  @override
  List<CartModel> build() {
    return [];
  }

  void addNewItem(CartModel model) {
    logger.i(state.length);
    state = [...state, model];
    logger.i(state.length);
    ref.read(cartMessageProvider.notifier).state = 'Item added to cart';
  }

  void removeFromCart(CartModel model) {
    state = state.where((m) => m.taskModel.id != model.taskModel.id).toList();
  }

  void increaseQuantity(int index) {
    final cartItem = state[index];
    final updatedCartItem = cartItem.copyWith(quantity: cartItem.quantity + 1);
    state = state
        .map(
          (m) => m.taskModel.id == updatedCartItem.taskModel.id
              ? updatedCartItem
              : m,
        )
        .toList();
  }

  void decreaseQuantity(int index)
  {
    if(state[index].quantity==1){
      removeFromCart(state[index]);
      return;
    }
    final allItem=List<CartModel>.from(state);
    final cartItem=state[index];
    final updatedCartItem=cartItem.copyWith(quantity: cartItem.quantity-1);
    allItem[index]=updatedCartItem;
    state=allItem;
  }


  clearCart() {
    state = [];
  }



  // ignore: avoid_public_notifier_properties
  double get totalPrice {
    var total = 0.0;
    for (var item in state) {
      total += (item.taskModel.id ?? 0) * item.quantity;
    }
    return total;
  }

}



final cartMessageProvider = StateProvider<String>((ref) => '');


