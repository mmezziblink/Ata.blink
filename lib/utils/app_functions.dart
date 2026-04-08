import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:blink_solution/data/repositories/authentification_repository.dart';
import 'package:blink_solution/models/user.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/utils/storage_utility.dart';
import 'package:blink_solution/views/screens/login/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppFunction {
  static String utf8Text(String text) {
    return utf8.decode(text.runes.toList());
  }

  static Color getPrimaryColor(bool isDarkMode) {
    return isDarkMode ? fourthColor : primaryColor;
  }

  static Color getReversePrimaryColor(bool isDarkMode) {
    return isDarkMode ? primaryColor : fourthColor;
  }

  static void logout() {
    Get.defaultDialog(
      backgroundColor: whiteColor,
      title: 'logout'.tr,
      titleStyle: TextStyle(
        color: blackColor,
        fontSize: MediaQuery.of(Get.context!).size.width * 0.05,
      ),
      middleText: 'logoutConfirmation'.tr,
      middleTextStyle: TextStyle(
        color: blackColor,
        fontSize: MediaQuery.of(Get.context!).size.width * 0.04,
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: lightColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
            ),
          ),
          onPressed: () => Get.back(),
          child: Container(
            width: MediaQuery.of(Get.context!).size.width * 0.3,
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'cancel'.tr,
                style: TextStyle(
                  color: blackColor,
                  fontSize: MediaQuery.of(Get.context!).size.width * 0.035,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: MediaQuery.of(Get.context!).size.width * 0.02),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: lightColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
            ),
          ),
          onPressed: () async {
            await StorageUtility.removeUserInfo();
            await StorageUtility.clearAccessToken();
            await Get.offAll(() => LoginScreen());
          },
          child: Container(
            width: MediaQuery.of(Get.context!).size.width * 0.3,
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'logout'.tr,
                style: TextStyle(
                  color: blackColor,
                  fontSize: MediaQuery.of(Get.context!).size.width * 0.035,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Future<User?> getUserFromAccessToken() async {
    try {
      // final AuthenticationService authenticationService = AuthenticationService();
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      String? userInfo = sharedPreferences.getString("token");
      if (userInfo != null && userInfo.isNotEmpty) {
        Map<String, dynamic> decodedToken = JwtDecoder.decode(userInfo);
        print('token : $decodedToken');
        User? user = User.fromJson(decodedToken);
        print("user : ${user.toJson()}");
        // if (user.exp * 1000 >= DateTime.timestamp().millisecondsSinceEpoch) {
        //   return user;
        // } else {
        // String? userInfoRefresh = await authenticationService.refreshToken(user);
        // Map<String, dynamic> decodedToken = JwtDecoder.decode(user);
        // User? user = User.fromJsonDecrypt(decodedToken);
        // await StorageUtility.saveAccessToken(userInfoRefresh);
        return user;
      }
      // }
      else {
        return null;
      }
    } catch (e) {
      print("my error is getUserFromAccessToken : $e");
      return null;
    }
  }

  static Future<User?> getUserFromGivenAccessToken(String? userInfo) async {
    if (userInfo != null) {
      final decodedToken = JwtDecoder.decode(userInfo);
      return User.fromJson(decodedToken);
    } else {
      return null;
    }
  }

  static String returnDate(DateTime dateSelected) {
    return '${dateSelected.year}-${dateSelected.month.toString().padLeft(2, '0')}-${dateSelected.day.toString().padLeft(2, '0')}';
  }

  static String returnDateTime(DateTime dateSelected) {
    return '${dateSelected.year}-${dateSelected.month.toString().padLeft(2, '0')}-${dateSelected.day.toString().padLeft(2, '0')}: ${dateSelected.hour.toString().padLeft(2, '0')}-${dateSelected.minute.toString().padLeft(2, '0')}';
  }

  static Future<bool> checkUserExpiration() async {
    var token = await StorageUtility.getAccessToken();
    if (token != null && token.isNotEmpty) {
      bool isExpired = JwtDecoder.isExpired(token);
      if (isExpired) {
        try {
          var user = await getUserFromAccessToken();
          final String? accessToken = await AuthenticationRepository.empty()
              .refreshToken(user);
          if (accessToken == null || accessToken.isEmpty) {
            await StorageUtility.removeUserInfo();
            await StorageUtility.clearAccessToken();
            return false;
          } else {
            await StorageUtility.clearAccessToken();
            await StorageUtility.saveAccessToken(accessToken);
            return true;
          }
        } catch (e) {
          await StorageUtility.removeUserInfo();
          await StorageUtility.clearAccessToken();

          print("my exception in refresh token is : $e");
          return false;
        }
      } else {
        return true;
      }
    } else {
      return false;
    }
  }

  // static Future<void> checkUserExpiration() async {
  //   var user = await getUserFromAccessToken();
  //   if (user != null) {
  //     if (user.exp * 1000 < DateTime.timestamp().millisecondsSinceEpoch) {
  //       try {
  //         SplashScreenController splashScreenController = Get.find();
  //         final String? accessToken = await splashScreenController.authRepository.refreshToken(user);
  //         if (accessToken == null || accessToken.isEmpty) {
  //           Get.snackbar(
  //             "Veuillez vous reconnecter 1",
  //             "échec de connection .",
  //             backgroundColor: Colors.red,
  //             colorText: Colors.white,
  //             icon: const Icon(
  //               Icons.error_outline_outlined,
  //               color: Colors.white,
  //             ),
  //             snackPosition: SnackPosition.TOP,
  //           );
  //           await StorageUtility.removeUserInfo();
  //           await StorageUtility.clearAccessToken();
  //           Get.offAll(() => LoginScreen());
  //         } else {
  //           await StorageUtility.clearAccessToken();
  //           await StorageUtility.saveAccessToken(accessToken);
  //         }
  //       } catch (e) {
  //         Get.snackbar(
  //           "Veuillez vous reconnecter",
  //           "échec de connection .",
  //           backgroundColor: Colors.red,
  //           colorText: Colors.white,
  //           icon: const Icon(
  //             Icons.error_outline_outlined,
  //             color: Colors.white,
  //           ),
  //           snackPosition: SnackPosition.TOP,
  //         );
  //         await StorageUtility.removeUserInfo();
  //         await StorageUtility.clearAccessToken();
  //         Get.offAll(() => LoginScreen());
  //         print("my exception is : $e");
  //       }
  //     }
  //   } else {
  //     Get.snackbar(
  //       "Veuillez vous reconnecter",
  //       "échec de connection .",
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //       icon: const Icon(
  //         Icons.error_outline_outlined,
  //         color: Colors.white,
  //       ),
  //       snackPosition: SnackPosition.TOP,
  //     );
  //     await StorageUtility.removeUserInfo();
  //     await StorageUtility.clearAccessToken();
  //     Get.offAll(() => LoginScreen());
  //   }
  // }
}
