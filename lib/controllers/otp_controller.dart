import 'dart:async';
import 'dart:convert';

import 'package:blink_solution/data/repositories/authentification_repository.dart';
import 'package:blink_solution/data/repositories/otp_repository.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/views/screens/login/change_password.dart';
import 'package:blink_solution/views/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:blink_solution/utils/encryption.dart';

import 'package:shared_preferences/shared_preferences.dart';

class OtpController extends GetxController {
  final OtpRepository _otpRepository = OtpRepository.empty();
  final AuthenticationRepository authRepository =
      AuthenticationRepository.empty();
  TextEditingController firstNumberTextController = TextEditingController();
  TextEditingController secondNumberTextController = TextEditingController();
  TextEditingController thirdNumberTextController = TextEditingController();
  TextEditingController fourthNumberTextController = TextEditingController();
  TextEditingController fifthNumberTextController = TextEditingController();
  TextEditingController sixthNumberTextController = TextEditingController();

  late FocusNode firstFocusNode;
  late FocusNode secondFocusNode;
  late FocusNode thirdFocusNode;
  late FocusNode fourthFocusNode;
  late FocusNode fifthFocusNode;
  late FocusNode sixthFocusNode;
  late bool isResetPassword;

  RxBool isloading = false.obs;

  @override
  void onInit() {
    super.onInit();

    firstFocusNode = FocusNode();
    secondFocusNode = FocusNode();
    thirdFocusNode = FocusNode();
    fourthFocusNode = FocusNode();
    fifthFocusNode = FocusNode();
    sixthFocusNode = FocusNode();
  }

  void sendOtp() async {
    try {
      var response = await _otpRepository.resendOtp();

      if (response != null) {
        print("resend otp response $response");

        var result = jsonDecode(response);
        if (result["status"] == "SUCCESS") {
          Get.snackbar(
            "success".tr,
            "otp renvoyer".tr,
            colorText: whiteColor,
            backgroundColor: Colors.green,
            snackPosition: SnackPosition.TOP,
          );
        } else {
          Get.snackbar(
            "Erreur".tr,
            "resend otp a échoué".tr,
            colorText: whiteColor,
            backgroundColor: Colors.red,
            snackPosition: SnackPosition.TOP,
          );
        }
      }
    } catch (e) {
      // Handle the exception or log it
      print('Error sending OTP: $e');
    } finally {
      startTimer();
    }
  }

  Future<void> resendPasswordOtp() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? uuid = prefs.getString("uuid");
    try {
      var response = await authRepository.ressetPasswordOtp(uuid!);

      if (response != null) {
        print("response reset password : $response");

        bool success = jsonDecode(response)["data"];

        print("success : $success");
        if (success) {
          Get.snackbar(
            "success".tr,
            "otp renvoyer".tr,
            colorText: whiteColor,
            backgroundColor: Colors.green,
            snackPosition: SnackPosition.TOP,
          );
        } else {
          Get.snackbar(
            "Erreur".tr,
            "resend otp a échoué".tr,
            colorText: whiteColor,
            backgroundColor: Colors.red,
            snackPosition: SnackPosition.TOP,
          );
        }
      }
    } catch (e) {
      print("erreur avec resend reset password $e");
    } finally {
      startTimer();
    }
  }

  @override
  void onClose() {
    super.onClose();
    stopTimer();
    firstFocusNode.dispose();
    secondFocusNode.dispose();
    thirdFocusNode.dispose();
    fourthFocusNode.dispose();
    fifthFocusNode.dispose();
    sixthFocusNode.dispose();
  }

  RxBool invalidOtp = false.obs;
  RxInt resendTime = 0.obs;
  Timer? countdownTimer;

  void startTimer() {
    resendTime.value = 60;
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      resendTime.value--;
      if (resendTime.value < 1) {
        countdownTimer?.cancel();
      }
    });
  }

  void stopTimer() {
    if (countdownTimer != null && countdownTimer!.isActive) {
      countdownTimer?.cancel();
    }
  }

  String strFormatting(int n) => n.toString().padLeft(2, '0');

  void verifyOTP() async {
    isloading.value = true;
    try {
      final otp =
          firstNumberTextController.text +
          secondNumberTextController.text +
          thirdNumberTextController.text +
          fourthNumberTextController.text +
          fifthNumberTextController.text +
          sixthNumberTextController.text;

      if (otp.length == 6) {
        print("check otp is :${Encryption.encryptText(otp)}");
        var response = await _otpRepository.checkOtp(otp);
        if (response != null) {
          print("response verify otp : $response");

          var result = jsonDecode(response)["data"];
          print("verify : $result");
          bool valide = result;

          if (valide) {
            clearTextControllers();

            Get.offAll(() => HomeScreen());
          } else {
            Get.snackbar("Accés refusé", "Code incorect");
          }
        } else {
          invalidOtp.value = true;
        }
      } else {
        Get.snackbar(
          "Erreur",
          "Veuiller remplir tous les champs",
          colorText: whiteColor,
          backgroundColor: Colors.red,
        );
      }
      // if (otp == '130485') {
      //   stopTimer();
      //   clearTextControllers();
      //   Get.to(()=> ResetNewPasswordScreen());
      // } else {
      //   invalidOtp.value = true;
      // }
    } catch (e) {
      print("Error verify otp : $e");
    }
  }

  Future<void> checkPasswordOTP() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? username = prefs.getString("uuid");

    try {
      final otp =
          firstNumberTextController.text +
          secondNumberTextController.text +
          thirdNumberTextController.text +
          fourthNumberTextController.text +
          fifthNumberTextController.text +
          sixthNumberTextController.text;

      if (otp.length == 6) {
        print("check otp is :${Encryption.encryptText(otp)}");
        var response = await _otpRepository.checkRessetPasswordOtp(
          otp,
          username!,
        );
        if (response != null) {
          print("response verify otp : $response");

          var result = jsonDecode(response)["data"];
          print("verify : $result");
          String? resetToken = result;

          if (resetToken != null) {
            clearTextControllers();
            await prefs.setString("resetToken", resetToken);

            Get.to(() => ChangePasswordScreen());
          } else {
            Get.snackbar("Accés refusé", "Code incorect");
          }
        } else {
          invalidOtp.value = true;
        }
      } else {
        Get.snackbar(
          "Erreur",
          "Veuiller remplir tous les champs",
          colorText: whiteColor,
          backgroundColor: Colors.red,
        );
      }
      // if (otp == '130485') {
      //   stopTimer();
      //   clearTextControllers();
      //   Get.to(()=> ResetNewPasswordScreen());
      // } else {
      //   invalidOtp.value = true;
      // }
    } catch (e) {
      print("Error verify otp : $e");
    }
  }

  void clearTextControllers() {
    firstNumberTextController.clear();
    secondNumberTextController.clear();
    thirdNumberTextController.clear();
    fourthNumberTextController.clear();
    fifthNumberTextController.clear();
    sixthNumberTextController.clear();
  }
}
