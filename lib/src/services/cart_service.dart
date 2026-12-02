
import 'package:dio/dio.dart';
import '../models/cart_model.dart';

class CartService {
  Dio dio = Dio();

  Future<CartResponseModel> getCart() async {
    try {
      final response = await dio.get(
        'https://dummyjson.com/carts/user/5',
      );

      return CartResponseModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load cart: $e');
    }
  }
}
