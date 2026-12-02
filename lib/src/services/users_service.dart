
import 'package:dio/dio.dart';
import '../models/users_model.dart';

class UsersService {
  Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
    ),
  );

  Future<UsersModel> getUsers() async {
    try {
      final response = await dio.get('/users');

      return UsersModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
