import 'package:blink_solution/controllers/profile_controller.dart';
import 'package:blink_solution/utils/Constants.dart';
import 'package:blink_solution/views/widgets/profile_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  ProfileController profileController = Get.put(ProfileController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.8,
        child: RefreshIndicator(
          color: primaryColor,
          onRefresh: () async {
            await profileController.user();
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Header

                // Profile Info
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.2),
                Obx(() {
                  if (profileController.isuploading.value) {
                    return Center(
                      child: CircularProgressIndicator(color: primaryColor),
                    );
                  }
                  return CircleAvatar(
                    radius: 45,
                    backgroundImage: profileController.imagePath.isNotEmpty
                        ? MemoryImage(profileController.imageBytes)
                        : AssetImage(
                            "assets/images/avatar.png",
                          ), // Ajoute ton image ici
                    backgroundColor: Colors.grey[200],
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: Icon(Icons.edit, size: 16, color: primaryColor),
                          onPressed: () async {
                            await profileController.uploadimage();
                          },
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                Obx(
                  () => Text(
                    profileController.username.value.isNotEmpty
                        ? profileController.username.value
                        : "Unknown",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 40),

                // Products and Team Projects

                // Menu Items
                Column(
                  children: [
                    SizedBox(height: 20),

                    ProfileMenu(
                      text: "logout".tr,
                      icon: "assets/icons/Log out.svg",
                      press: () {
                        profileController.logout();
                      },
                    ),
                    /*
                ProfileMenu(
                  text: "language".tr,
                  icon: "assets/icons/Conversation.svg",
                  press: () {
                    //Get.to(() => LanguagesScreen());
                  },
                ),
                */
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileListTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const ProfileListTile({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 28),
      title: Text(label, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}
