
import 'package:dio/dio.dart';
import '../models/cart_add_model.dart';

class CartAddService {
  Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<CartAddModel> addCart({
    required int userId,
    required List<Map<String, dynamic>> products,
  }) async {
    try {
      final response = await dio.post(
        '/carts/add',
        data: {
          'userId': userId,
          'products': products,
        },
      );

      return CartAddModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
