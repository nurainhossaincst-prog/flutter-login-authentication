
import 'package:get/get.dart';
import '../models/cart_model.dart';
import '../services/cart_service.dart';

class CartController extends GetxController {
  CartService cartService = CartService();

  RxBool isLoading = false.obs;

  RxList<CartModel> cartList = <CartModel>[].obs;

  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getCartData();
  }

  Future<void> getCartData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await cartService.getCart();

      cartList.assignAll(response.carts);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
