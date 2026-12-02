import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/user_controller.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final UserController controller = Get.put(UserController());

  static const Color primaryColor = Color(0xff5146E5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 50, color: Colors.red),
                const SizedBox(height: 10),
                Text(controller.errorMessage.value),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: controller.getUserProfile,
                  child: const Text('Try Again'),
                ),
              ],
            ),
          );
        }

        final user = controller.user.value;

        if (user == null) {
          return const Center(child: Text('No User Data Found'));
        }

        return RefreshIndicator(
          onRefresh: controller.getUserProfile,

          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                // PROFILE HEADER
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.grey.shade200,
                        backgroundImage:
                            user.image != null && user.image!.isNotEmpty
                            ? NetworkImage(user.image!)
                            : null,
                        child: user.image == null || user.image!.isEmpty
                            ? const Icon(Icons.person, size: 55)
                            : null,
                      ),

                      const SizedBox(height: 15),

                      Text(
                        '${user.firstName ?? ''} ${user.lastName ?? ''}',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        '@${user.username ?? ''}',
                        style: const TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(height: 12),

                      Chip(
                        label: Text(user.role?.toUpperCase() ?? 'USER'),
                        avatar: const Icon(Icons.verified, color: Colors.green),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // PERSONAL INFORMATION
                sectionCard(
                  title: 'Personal Information',
                  icon: Icons.person,
                  children: [
                    item(Icons.badge, 'User ID', user.id),
                    item(Icons.person, 'First Name', user.firstName),
                    item(Icons.person_outline, 'Last Name', user.lastName),
                    item(Icons.person_outline, 'Maiden Name', user.maidenName),
                    item(Icons.cake, 'Age', user.age),
                    item(Icons.transgender, 'Gender', user.gender),
                    item(Icons.email, 'Email', user.email),
                    item(Icons.phone, 'Phone', user.phone),
                    item(Icons.alternate_email, 'Username', user.username),
                    item(Icons.calendar_month, 'Birth Date', user.birthDate),
                    item(Icons.bloodtype, 'Blood Group', user.bloodGroup),
                  ],
                ),

                // PHYSICAL INFORMATION
                sectionCard(
                  title: 'Physical Information',
                  icon: Icons.accessibility_new,
                  children: [
                    item(Icons.height, 'Height', user.height),
                    item(Icons.monitor_weight, 'Weight', user.weight),
                    item(Icons.remove_red_eye, 'Eye Color', user.eyeColor),
                    item(Icons.color_lens, 'Hair Color', user.hair?.color),
                    item(Icons.face, 'Hair Type', user.hair?.type),
                  ],
                ),

                // ADDRESS INFORMATION
                sectionCard(
                  title: 'Address Information',
                  icon: Icons.location_on,
                  children: [
                    item(Icons.home, 'Address', user.address?.address),
                    item(Icons.location_city, 'City', user.address?.city),
                    item(Icons.map, 'State', user.address?.state),
                    item(Icons.code, 'State Code', user.address?.stateCode),
                    item(
                      Icons.markunread_mailbox,
                      'Postal Code',
                      user.address?.postalCode,
                    ),
                    item(Icons.public, 'Country', user.address?.country),
                    item(
                      Icons.gps_fixed,
                      'Latitude',
                      user.address?.coordinates?.lat,
                    ),
                    item(
                      Icons.gps_fixed,
                      'Longitude',
                      user.address?.coordinates?.lng,
                    ),
                  ],
                ),

                // EDUCATION
                sectionCard(
                  title: 'Education Information',
                  icon: Icons.school,
                  children: [item(Icons.school, 'University', user.university)],
                ),

                // COMPANY INFORMATION
                sectionCard(
                  title: 'Company Information',
                  icon: Icons.business,
                  children: [
                    item(Icons.business, 'Company Name', user.company?.name),
                    item(Icons.work, 'Department', user.company?.department),
                    item(Icons.badge, 'Job Title', user.company?.title),
                    item(
                      Icons.home_work,
                      'Office Address',
                      user.company?.address?.address,
                    ),
                    item(
                      Icons.location_city,
                      'Office City',
                      user.company?.address?.city,
                    ),
                    item(
                      Icons.map,
                      'Office State',
                      user.company?.address?.state,
                    ),
                    item(
                      Icons.markunread_mailbox,
                      'Office Postal Code',
                      user.company?.address?.postalCode,
                    ),
                    item(
                      Icons.public,
                      'Office Country',
                      user.company?.address?.country,
                    ),
                    item(
                      Icons.gps_fixed,
                      'Office Latitude',
                      user.company?.address?.coordinates?.lat,
                    ),
                    item(
                      Icons.gps_fixed,
                      'Office Longitude',
                      user.company?.address?.coordinates?.lng,
                    ),
                  ],
                ),

                // BANK INFORMATION
                sectionCard(
                  title: 'Bank Information',
                  icon: Icons.account_balance,
                  children: [
                    item(Icons.credit_card, 'Card Type', user.bank?.cardType),
                    item(
                      Icons.credit_card,
                      'Card Number',
                      user.bank?.cardNumber,
                    ),
                    item(
                      Icons.date_range,
                      'Card Expire',
                      user.bank?.cardExpire,
                    ),
                    item(
                      Icons.currency_exchange,
                      'Currency',
                      user.bank?.currency,
                    ),
                    item(Icons.account_balance, 'IBAN', user.bank?.iban),
                  ],
                ),

                // CRYPTO INFORMATION
                sectionCard(
                  title: 'Crypto Information',
                  icon: Icons.currency_bitcoin,
                  children: [
                    item(Icons.currency_bitcoin, 'Coin', user.crypto?.coin),
                    item(Icons.wallet, 'Wallet', user.crypto?.wallet),
                    item(Icons.network_check, 'Network', user.crypto?.network),
                  ],
                ),

                // OTHER INFORMATION
                sectionCard(
                  title: 'Other Information',
                  icon: Icons.info_outline,
                  children: [
                    item(Icons.computer, 'IP Address', user.ip),
                    item(Icons.devices, 'MAC Address', user.macAddress),
                    item(Icons.numbers, 'EIN', user.ein),
                    item(Icons.fingerprint, 'SSN', user.ssn),
                    item(Icons.web, 'User Agent', user.userAgent),
                  ],
                ),

                const SizedBox(height: 20),

                // REFRESH BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton.icon(
                    onPressed: controller.getUserProfile,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh Profile'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      }),
    );
  }

  // SECTION CARD
  Widget sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: primaryColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ...children,
        ],
      ),
    );
  }

  // REUSABLE ITEM
  Widget item(IconData icon, String title, dynamic value) {
    if (value == null || value.toString().isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryColor, size: 21),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                const SizedBox(height: 5),

                SelectableText(
                  value.toString(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
