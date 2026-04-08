import 'package:blink_solution/controllers/login_controller.dart';
import 'package:blink_solution/utils/Constants.dart';
import 'package:blink_solution/views/screens/login/change_password.dart';
import 'package:blink_solution/views/screens/login/register_screen.dart';
import 'package:blink_solution/views/screens/login/reset_password.dart';
import 'package:blink_solution/views/screens/ocr_screen.dart';
import 'package:blink_solution/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff3f6fd),
      bottomNavigationBar: CopyrightBar(), // fond bleu très clair
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: loginController.formKey,
            child: Column(
              children: [
                // ---- ICON TOP ----
                Container(
                  width: 140,
                  height: 70,

                  child: Image.asset('assets/images/logo.png'),
                ),

                const SizedBox(height: 10),

                // ---- TITLE ----
                const Text(
                  "Espace client",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 8),
                Text(
                  "Connectez-vous pour continuer",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),

                const SizedBox(height: 40),

                // ---- EMAIL ----
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextFormField(
                    controller: loginController.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      labelText: "Adresse e-mail",
                      hintText: "Entrez votre email",
                    ),

                    validator: (value) {
                      if (!loginController.validateEmail(value!)) {
                        return "Un email valide est requis";
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // ---- PASSWORD ----
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Obx(
                    () => TextFormField(
                      controller: loginController.passwordController,
                      keyboardType: TextInputType.text,
                      obscureText: loginController.pswVisible.value,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        labelText: "Mot de passe",
                        hintText: "Entrez votre mot de passe",
                        suffixIcon: IconButton(
                          icon: Icon(
                            loginController.pswVisible.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            loginController.pswVisible.value =
                                !loginController.pswVisible.value;
                          },
                        ),
                      ),
                      validator: (value) {
                        if (!loginController.validatePassword(value!)) {
                          return "Un mot de passe valide  est requis";
                        }
                        return null;
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // ---- FORGOT PASSWORD ----
                Row(
                  children: [
                    Text(
                      'remember_me'.tr,
                      style: TextStyle(
                        color: blackColor,
                        fontSize: MediaQuery.sizeOf(context).height * 0.020,
                      ),
                    ),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.015),
                    Obx(
                      () => Container(
                        height: MediaQuery.sizeOf(context).height * 0.025,
                        width: MediaQuery.sizeOf(context).height * 0.025,
                        child: Transform.scale(
                          scale: MediaQuery.sizeOf(context).height * 0.02 / 20,
                          child: Checkbox(
                            value: loginController.rememberMe.value,
                            activeColor: primaryColor,
                            checkColor: whiteColor,
                            onChanged: (value) {
                              loginController.rememberMe.value =
                                  !loginController.rememberMe.value;
                            },
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {
                        Get.to(() => ResetPasswordScreen());
                      },
                      child: const Text(
                        "Mot de passe oublié ?",
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ---- SIGN IN BUTTON ----
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: Obx(() {
                    if (loginController.isLoading.value) {
                      return Center(
                        child: CircularProgressIndicator(color: primaryColor),
                      );
                    }
                    return ElevatedButton(
                      onPressed: () {
                        if (loginController.formKey.currentState!.validate()) {
                          // Envoie les données ou fais une action

                          loginController.login();
                        } else {
                          if (!Get.isSnackbarOpen) {
                            Get.snackbar(
                              'Erreur',
                              'Veuillez remplir tous les champs correctement',
                              snackPosition: SnackPosition.TOP,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        "Se connecter",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 20),

                // ---- SIGN UP ----
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Vous n'avez pas de compte ?"),
                    TextButton(
                      onPressed: () {
                        Get.to(() => RegisterScreen());
                      },
                      child: const Text(
                        "S'inscrire",
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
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
