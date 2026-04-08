import 'package:bridge_assist/controllers/login_controller.dart';
import 'package:bridge_assist/utils/Constants.dart';
import 'package:bridge_assist/views/screens/login/register_screen.dart';
import 'package:bridge_assist/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});
  final LoginController loginController = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryColor),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      bottomNavigationBar: CopyrightBar(),
      backgroundColor: const Color(0xfff3f6fd), // fond bleu très clair
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: loginController.changepasswordKey,
            child: Column(
              children: [
                // ---- ICON TOP ----
                Container(
                  width: 140,
                  height: 70,

                  child: Image.asset('assets/images/logobrige.png'),
                ),

                const SizedBox(height: 10),

                // ---- TITLE ----
                const Text(
                  "Modifier mot de passe",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 8),
                Text(
                  "Entrer votre nouveau mot de passe",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),

                const SizedBox(height: 40),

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
                      controller: loginController.resetPasswordController,
                      obscureText: loginController.pswVisible.value,
                      keyboardType: TextInputType.text,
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
                          return "Un mot de passe valide est requis";
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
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
                      controller: loginController.confirmController,
                      keyboardType: TextInputType.text,
                      obscureText: loginController.confirmVisible.value,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        labelText: "Confirmez mot de passe",
                        hintText: "Confirmez votre mot de passe",
                        suffixIcon: IconButton(
                          icon: Icon(
                            loginController.confirmVisible.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            loginController.confirmVisible.value =
                                !loginController.confirmVisible.value;
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Une confirmation  est requise";
                        }
                        if (value !=
                            loginController.resetPasswordController.text) {
                          return "la confirmation ne correspond pas au mot de passe";
                        }
                        return null;
                      },
                    ),
                  ),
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
                        if (loginController.changepasswordKey.currentState!
                            .validate()) {
                          // Envoie les données ou fais une action

                          loginController.changePassword();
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
                        "Modifier",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
