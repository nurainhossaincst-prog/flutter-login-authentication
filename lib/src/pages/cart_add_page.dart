import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_add_controller.dart';

class CartAddPage extends StatelessWidget {
  CartAddPage({super.key});

  final CartAddController controller = Get.put(CartAddController());

  final TextEditingController productIdController = TextEditingController(
    text: '1',
  );

  final TextEditingController quantityController = TextEditingController(
    text: '1',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Cart')),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Obx(() {
          final cart = controller.cartData.value;

          return ListView(
            children: [
              TextField(
                controller: productIdController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Product ID',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : () {
                        final productId = int.tryParse(
                          productIdController.text,
                        );
                        final quantity = int.tryParse(quantityController.text);

                        if (productId == null ||
                            quantity == null ||
                            productId <= 0 ||
                            quantity <= 0) {
                          Get.snackbar(
                            'Error',
                            'Enter valid Product ID and Quantity',
                          );
                          return;
                        }

                        controller.addCart(
                          productId: productId,
                          quantity: quantity,
                        );
                      },
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text('Add To Cart'),
              ),

              const SizedBox(height: 20),

              if (cart != null) ...[
                const Text(
                  'Cart Details',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                Text('Cart ID: ${cart.id}'),
                Text('User ID: ${cart.userId}'),

                const Divider(),

                ...?cart.products?.map((product) {
                  return Card(
                    child: ListTile(
                      leading: Image.network(
                        product.thumbnail ?? '',
                        width: 55,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.image);
                        },
                      ),
                      title: Text(product.title ?? ''),
                      subtitle: Text(
                        'Price: \$${product.price}\n'
                        'Quantity: ${product.quantity}\n'
                        'Total: \$${product.total}',
                      ),
                    ),
                  );
                }),

                const Divider(),

                Text('Total: \$${cart.total}'),
                Text('Discounted Total: \$${cart.discountedTotal}'),
                Text('Total Products: ${cart.totalProducts}'),
                Text('Total Quantity: ${cart.totalQuantity}'),
              ],
            ],
          );
        }),
      ),
    );
  }
}
