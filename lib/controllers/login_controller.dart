import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:blink_solution/models/company.dart';
import 'package:blink_solution/views/screens/login/login_screen.dart';
import 'package:blink_solution/views/otp/otp_password.dart';
import 'package:blink_solution/views/otp/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:blink_solution/data/repositories/authentification_repository.dart';

import 'package:blink_solution/views/screens/home_screen.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  File? image;
  String scannedText = '';
  String? email;
  String? phone;
  String uuid = "";
  String? accessOtp;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  TextEditingController emailRegisterController = TextEditingController();
  TextEditingController passwordRegisterController = TextEditingController();
  TextEditingController matriculeController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController confirmController = TextEditingController();
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  final AuthenticationRepository authRepository =
      AuthenticationRepository.empty();
  final RxBool pswVisible = true.obs;
  final RxBool confirmVisible = true.obs;
  final RxBool rememberMe = false.obs;
  final RxBool emailError = false.obs;
  final RxBool pswError = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> registerKey = GlobalKey<FormState>();
  final GlobalKey<FormState> resetpasswordKey = GlobalKey<FormState>();
  final GlobalKey<FormState> changepasswordKey = GlobalKey<FormState>();
  RxInt company = 0.obs;

  TextEditingController resetPasswordemailController = TextEditingController();
  TextEditingController resetPasswordController = TextEditingController();
  RxList<Company> companies = <Company>[].obs;

  RxBool isLoading = false.obs;
  @override
  Future<void> onInit() async {
    loadpreferences();
    findcomps();
    super.onInit();
  }

  void findcomps() async {
    await findCompanies();
  }

  Future<void> signin() async {
    Get.offAll(() => HomeScreen());
  }

  bool validatePassword(String password) {
    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$');
    if (password.isEmpty) {
      return false;
    } else if (regex.hasMatch(password)) {
      return true;
    } else {
      return false;
    }
  }

  bool validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (email.isEmpty) {
      return false;
    } else if (emailRegex.hasMatch(email)) {
      return true;
    } else {
      return false;
    }
  }

  void clearLoginFields() {
    emailController.clear();
    passwordController.clear();
  }

  void clearRegisterFields() {
    matriculeController.clear();
    mobileController.clear();
    emailRegisterController.clear();
    passwordRegisterController.clear();
    confirmController.clear();
    firstnameController.clear();
    lastnameController.clear();
    company.value = 0;
  }

  Future<void> saveUserTokenLocally(String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString("token", token);
  }

  Future<void> extractSaveInfoFromToken(String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString("token", token);

    sharedPreferences.setString("username", emailController.text);

    if (rememberMe.value) {
      sharedPreferences.setBool("isLoged", true);
    }
  }

  Future<void> findCompanies() async {
    print("finding companies");
    try {
      var response = await authRepository.findCompanies();
      if (response != null) {
        for (var comp in response) {
          companies.add(Company.fromJson(comp));
        }
      } else {
        print("no companies");
      }
    } catch (e) {
      print("Error fetch companies: $e");
    }
  }

  Future<String> submitFunction() async {
    print(
      "email : ${emailController.text} and password : ${passwordController.text}",
    );
    var response = await authRepository.login(
      emailController.text.toLowerCase(),
      passwordController.text,
    );
    if (response != null) {
      String token = response['accessToken'];
      accessOtp = response['accessOtp'];
      print("the token is $token");
      print("the otp is $accessOtp");
      //     .then((value) async {
      //   if (value != null) {
      //     fsmToken = await FirebaseMessaging.instance.getToken();
      //   }
      // })

      return token;
    } else {
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          'Erreur',
          'Probleme de connection. Veuillez contacter le support technique.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      print("no token");
      return "";
    }
  }

  Future<void> resetPassword() async {
    isLoading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    uuid = resetPasswordemailController.text;
    try {
      var response = await authRepository.ressetPasswordOtp(uuid);

      if (response != null) {
        print("response reset password : $response");

        bool success = jsonDecode(response)["data"];

        print("success : $success");
        if (success) {
          Get.to(() => OtpPasswordscreen());
          await prefs.setString("uuid", uuid);
        } else {
          if (!Get.isSnackbarOpen) {
            Get.snackbar(
              'Erreur',
              'Adresse email invalide',
              snackPosition: SnackPosition.TOP,
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
          }
          print("email invalide");
        }
      }
    } catch (e) {
      print("erreur avec reset password $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changePassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLoading.value = true;
    print("noveau mot de passe : ${resetPasswordController.text}");
    try {
      var response = await authRepository.changePassword(
        resetPasswordController.text,
      );
      print("response changed password : $response");
      if (response["status"] == "SUCCESS") {
        await prefs.remove("resetToken");
        await prefs.remove("uuid");
        Get.offAll(() => LoginScreen());
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      print("erreur avec change password $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<String> signup() async {
    print(
      "email : ${emailRegisterController.text} and password : ${passwordRegisterController.text} and company : ${company.value} and refcode : ${matriculeController.text} and mobile : ${mobileController.text} and firstname : ${firstnameController.text} and lastname ${lastnameController.text}",
    );
    var response = await authRepository.register(
      company.value.toString(),
      matriculeController.text,

      mobileController.text,
      emailRegisterController.text.toLowerCase(),
      firstnameController.text.toUpperCase(),
      lastnameController.text.toUpperCase(),
      passwordRegisterController.text,
      confirmController.text,
    );
    if (response != null) {
      if (response == "400") {
        return "400";
      }
      String token = response["accessToken"];
      print("the token is $token");
      //     .then((value) async {
      //   if (value != null) {
      //     fsmToken = await FirebaseMessaging.instance.getToken();
      //   }
      // })

      return token;
    } else {
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          'Erreur',
          'Probleme de connection. Veuillez contacter le support technique.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      print("no token");
      return "";
    }
  }

  void login() async {
    isLoading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print("login");

    // if (validateEmail() && validatePassword()) {
    try {
      String loginResult = await submitFunction();
      if (loginResult.isNotEmpty) {
        await extractSaveInfoFromToken(loginResult);
        clearLoginFields();
        if (accessOtp != null) {
          Get.to(() => Otpscreen());
        } else {
          Get.offAll(() => HomeScreen());
        }
      }
    } catch (e) {
      print("Error during login: $e");
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          "Erreur d'authentification",
          "La connection a échoué. Veuillez réessayer.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  void register() async {
    isLoading.value = true;
    print("register");
    // if (validateEmail() && validatePassword()) {
    try {
      String registerResult = await signup();
      if (registerResult.isNotEmpty) {
        if (registerResult == "400") {
          if (!Get.isSnackbarOpen) {
            Get.snackbar(
              "Erreur d'authentification",
              "L'utilisateur existe deja ou un probleme de connection. Contacter l'administration.",
              snackPosition: SnackPosition.TOP,
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
          }
        } else {
          await extractSaveInfoFromToken(registerResult);
          clearRegisterFields();
          Get.to(() => Otpscreen());
        }
      }
    } catch (e) {
      print("Error during register: $e");
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          "Erreur d'authentification",
          "L'inscription a échoué. Veuillez réessayer.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadpreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isRememberMe = prefs.getBool("isLoged");
    String? username = prefs.getString("username");
    if (isRememberMe != null && isRememberMe) {
      rememberMe.value = true;
    } else {
      rememberMe.value = false;
    }
    if (username != null) {
      emailController.text = username;
    }
  }

  ///  Annuler le Timer à la fermeture du Controller
  @override
  void onClose() {
    super.onClose();
  }
}
