import 'package:flutter/material.dart';
import 'package:fullecomers/src/controllers/auth_controller.dart';
import 'package:fullecomers/src/models/login_model.dart';
import 'package:fullecomers/src/pages/cart_add_page.dart';
import 'package:fullecomers/src/pages/cart_page.dart';
import 'package:fullecomers/src/pages/users_page.dart';

import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  final UserModel? user;
  HomePage({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Page')),
      body: Column(
        children: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  Get.to(() => CartPage());
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.deepOrange,
                    ),

                    child: Center(
                      child: Text(
                        'My Cart',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.to(() => CartAddPage());
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.deepOrange,
                    ),

                    child: Center(
                      child: Text(
                        'My Add Cart',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          ////////////////////////////////////////////////
          Row(
            children: [
              InkWell(
                onTap: () {
                  Get.to(() => CartPage());
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.deepOrange,
                    ),

                    child: Center(
                      child: Text(
                        'Ussers List',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.to(() => UsersPage());
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.deepOrange,
                    ),

                    child: Center(
                      child: Text(
                        'Users List',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          InkWell(
            onTap: () {
              final AuthController authcontroller = Get.put(AuthController());
              authcontroller.logout();
            },
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.red,
              ),
              child: Center(child: Text('logout')),
            ),
          ),
        ],
      ),
    );
  }
}
