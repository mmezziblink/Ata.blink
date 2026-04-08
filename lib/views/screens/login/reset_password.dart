import 'package:bridge_assist/controllers/login_controller.dart';
import 'package:bridge_assist/utils/Constants.dart';
import 'package:bridge_assist/views/screens/login/register_screen.dart';
import 'package:bridge_assist/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});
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
            key: loginController.resetpasswordKey,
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
                  "Reset mot de passe",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 8),
                Text(
                  "Entrer votre adresse email",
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
                  child: TextFormField(
                    controller: loginController.resetPasswordemailController,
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
                        if (loginController.resetpasswordKey.currentState!
                            .validate()) {
                          // Envoie les données ou fais une action

                          loginController.resetPassword();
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
                        "Reset",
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
