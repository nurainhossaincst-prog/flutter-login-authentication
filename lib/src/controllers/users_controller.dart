 
import 'package:get/get.dart';
import '../models/users_model.dart';
import '../services/users_service.dart';

class UsersController extends GetxController {
  UsersService usersService = UsersService();

  RxList<UserModel> userList = <UserModel>[].obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getUsers();
  }

  Future<void> getUsers() async {
    try {
      isLoading.value = true;

      final result = await usersService.getUsers();

      userList.value = result.users ?? [];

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
