import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:blink_solution/data/repositories/authentification_repository.dart';
import 'package:blink_solution/models/user.dart';
import 'package:blink_solution/utils/app_functions.dart';
import 'package:blink_solution/utils/storage_utility.dart';
import 'package:blink_solution/views/screens/home_screen.dart';
import 'package:blink_solution/views/screens/login/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final AuthenticationRepository authRepository =
      AuthenticationRepository.empty();

  @override
  void onInit() async {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  bool isNewerVersion(String currentVersion, String latestVersion) {
    List<int> currentParts = currentVersion.split('.').map(int.parse).toList();
    List<int> latestParts = latestVersion.split('.').map(int.parse).toList();

    for (int i = 0; i < latestParts.length; i++) {
      int current = (i < currentParts.length) ? currentParts[i] : 0;
      int latest = latestParts[i];

      if (latest > current) {
        return true;
      } else if (latest < current) {
        return false;
      }
    }
    return false;
  }

  proceedTo() async {
    try {
      final bool? isLogged = await StorageUtility.getUserInfo();

      if (isLogged != null) {
        User? user = await AppFunction.getUserFromAccessToken();
        if (user != null &&
            user.exp * 1000 >= DateTime.timestamp().millisecondsSinceEpoch) {
          Get.offAll(() => HomeScreen());
        } else {
          if (isLogged) {
            final String? accessToken = await authRepository.refreshToken(user);
            if (accessToken == null || accessToken.isEmpty) {
              Get.snackbar(
                'pleaseReLogin'.tr,
                'connectionFailed'.tr,
                backgroundColor: Colors.red,
                colorText: Colors.white,
                icon: const Icon(
                  Icons.error_outline_outlined,
                  color: Colors.white,
                ),
                snackPosition: SnackPosition.TOP,
              );
              handleLogout();
            } else {
              await StorageUtility.clearAccessToken();
              await StorageUtility.saveAccessToken(accessToken);
              Get.offAll(() => HomeScreen());
            }
          } else {
            await handleLogout();
          }
        }
      } else {
        await handleLogout();
      }
    } catch (e) {
      print("Error in proceedTo: $e");
      await handleLogout();
    }
  }

  checklogin() async {
    bool? isLoged;
    print("the info is !!");
    SharedPreferences preferences = await SharedPreferences.getInstance();
    isLoged = preferences.getBool("isLoged");

    print("clé stockée : ${preferences.getKeys()}");
    if (isLoged != null && isLoged == true) {
      String? token = preferences.getString("token");
      if (token != null) {
        print("token found in splash screen $token");
        User? user = await AppFunction.getUserFromAccessToken();
        if (user != null &&
            user.exp * 1000 >= DateTime.timestamp().millisecondsSinceEpoch) {
          Get.offAll(() => HomeScreen());
        } else {
          if (isLoged) {
            print("refreshing token function called");
            final String? accessToken = await authRepository.refreshToken(user);
            if (accessToken == null || accessToken.isEmpty) {
              Get.snackbar(
                'pleaseReLogin'.tr,
                'connectionFailed'.tr,
                backgroundColor: Colors.red,
                colorText: Colors.white,
                icon: const Icon(
                  Icons.error_outline_outlined,
                  color: Colors.white,
                ),
                snackPosition: SnackPosition.TOP,
              );
              await handleLogout();
            } else {
              await preferences.remove("token");
              await preferences.setString("token", accessToken);
              Get.off(() => HomeScreen());
            }
          } else {
            await handleLogout();
          }
        }
      } else {
        await handleLogout();
      }
      Get.off(() => HomeScreen());
    } else {
      await handleLogout();
    }
  }

  Future<void> handleLogout() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    try {
      await sharedPreferences.remove("token");
      await sharedPreferences.remove("username");
      await sharedPreferences.remove("isLoged");

      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAll(() => LoginScreen());
      });
    } catch (e) {
      print("Error in handleLogout: $e");
    }
  }
}
