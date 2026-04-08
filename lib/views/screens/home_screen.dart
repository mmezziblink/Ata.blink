import 'dart:io';

import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/controllers/home_controller.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/views/screens/dashboard_screen.dart';
import 'package:blink_solution/views/screens/folder/folders_screen.dart';
import 'package:blink_solution/views/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:blink_solution/controllers/navigation_controller.dart';

import 'package:blink_solution/views/screens/settings_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final NavigationController navController = Get.put(NavigationController());
  final HomeController homeController = Get.put(HomeController());
  final FolderController folderController = Get.put(FolderController());

  final List<Widget> pages = [
    DashboardScreen(),
    FoldersScreen(),
    //SettingsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (navController.selectedIndex.value != 0) {
          navController.changeTab(0);
        } else {
          exit(0);
        }
      },
      child: Obx(
        () => Scaffold(
          resizeToAvoidBottomInset: false,
          extendBody: true,
          backgroundColor: const Color(0xfff3f6fd),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            //  leading: Icon(Icons.person, color: primaryColor, size: 30),
            title: Obx(() {
              // Si logoBytes a été chargé → afficher l'image mémoire
              if (homeController.logoBytes.value != null) {
                return Image.memory(
                  homeController.logoBytes.value!,
                  width: 100,
                  fit: BoxFit.cover,
                );
              }
              if (homeController.islogocharging.value) {
                return CircularProgressIndicator(color: primaryColor);
              }

              // Sinon, afficher le logo par défaut (placeholder)
              return Image.asset('assets/images/logo.png', height: 30);
            }),
            /*
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_none,
                  color: primaryColor,
                  size: 28,
                ),
              ),
            ],
            */
          ),

          body: IndexedStack(
            index: navController.selectedIndex.value,
            children: pages,
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: whiteColor,
            currentIndex: navController.selectedIndex.value,
            onTap: navController.changeTab,
            selectedItemColor: primaryColor,
            unselectedItemColor: Colors.grey,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
              BottomNavigationBarItem(
                icon: Icon(Icons.folder),
                label: 'Dossiers',
              ),
              /*
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'Parametres'.tr,
              ),
*/
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
