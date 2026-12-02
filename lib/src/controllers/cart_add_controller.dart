
import 'package:get/get.dart';
import '../models/cart_add_model.dart';
import '../services/cart_add_service.dart';

class CartAddController extends GetxController {
  CartAddService cartAddService = CartAddService();

  RxBool isLoading = false.obs;

  Rxn<CartAddModel> cartData = Rxn<CartAddModel>();

  Future<void> addCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      isLoading.value = true;

      final result = await cartAddService.addCart(
        userId: 1,
        products: [
          {
            'id': productId,
            'quantity': quantity,
          },
        ],
      );

      cartData.value = result;

      Get.snackbar(
        'Success',
        'Product added successfully',
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
