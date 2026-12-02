import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/users_controller.dart';

class UsersPage extends StatelessWidget {
  UsersPage({super.key});

  final UsersController controller = Get.put(UsersController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users List'), centerTitle: true),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.userList.isEmpty) {
          return const Center(child: Text('No Users Found'));
        }

        return RefreshIndicator(
          onRefresh: controller.getUsers,
          child: ListView.builder(
            itemCount: controller.userList.length,
            itemBuilder: (context, index) {
              final user = controller.userList[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundImage: user.image != null
                        ? NetworkImage(user.image!)
                        : null,
                    child: user.image == null ? const Icon(Icons.person) : null,
                  ),

                  title: Text(
                    '${user.firstName} ${user.lastName}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Email: ${user.email}'),
                      Text('Phone: ${user.phone}'),
                      Text('Age: ${user.age}'),
                      Text('Gender: ${user.gender}'),
                      Text('Username: ${user.username}'),
                    ],
                  ),

                  trailing: Text('#${user.id}'),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
