import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/add_to_cart/presentation/notifier/cart_notifier.dart';

import '../../home/presentation/notifier/dark_light_mode.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart'),actions: [
        ToggleLightAndDarkMode(),
      ],),
      body: CartScreenBody(),
    );
  }
}

class CartScreenBody extends ConsumerWidget {
  const CartScreenBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(cartProvider);
    final controller = ref.read(cartProvider.notifier);

    return list.isEmpty
        ? const Center(child: Text('Empty'))
        : Column(
            children: [
              Text(controller.totalPrice.toString()),
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: const EdgeInsets.all(20),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(width: 3, color: Colors.black),
                      ),
                      child: IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(list[index].taskModel.title ?? ''),
                                Spacer(),
                                Text(list[index].quantity.toString()),
                              ],
                            ),
                            SizedBox(height: 30),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    controller.increaseQuantity(index);
                                  },
                                  icon: Icon(Icons.add),
                                ),
                                SizedBox(width: 4),
                                InkWell(
                                  onTap: () {
                                    controller.decreaseQuantity(index);
                                  },
                                  child: Icon(Icons.remove),
                                ),
                                Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    controller.removeFromCart(list[index]);
                                  },
                                  child: Icon(Icons.delete),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
  }
}



class ToggleLightAndDarkMode extends ConsumerWidget {
  const ToggleLightAndDarkMode({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.read(lightOrDarkProvider);
    return Switch(
         activeColor: Colors.yellow,
        value: value, onChanged: (value){
      ref.read(lightOrDarkProvider.notifier).toggleMode();
    });
  }
}

