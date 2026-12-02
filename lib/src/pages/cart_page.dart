import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (cartController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (cartController.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(cartController.errorMessage.value),
                ElevatedButton(
                  onPressed: cartController.getCartData,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (cartController.cartList.isEmpty) {
          return const Center(child: Text('No Cart Found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: cartController.cartList.length,
          itemBuilder: (context, index) {
            final cart = cartController.cartList[index];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 15),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cart ID: ${cart.id}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text('User ID: ${cart.userId}'),
                    Text('Total Products: ${cart.totalProducts}'),
                    Text('Total Quantity: ${cart.totalQuantity}'),

                    const Divider(),

                    ...cart.products.map((product) {
                      return Card(
                        color: Colors.grey.shade100,
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              Image.network(
                                product.thumbnail,
                                height: 80,
                                width: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const SizedBox(
                                    height: 80,
                                    width: 80,
                                    child: Icon(Icons.image_not_supported),
                                  );
                                },
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text('Price: \$${product.price}'),
                                    Text('Quantity: ${product.quantity}'),
                                    Text('Total: \$${product.total}'),
                                    Text(
                                      'Discount: ${product.discountPercentage}%',
                                    ),
                                    Text(
                                      'Discounted Total: \$${product.discountedTotal}',
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    const Divider(),

                    Text(
                      'Total: \$${cart.total}',
                      style: const TextStyle(fontSize: 16),
                    ),

                    Text(
                      'Discounted Total: \$${cart.discountedTotal}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
