import 'package:bridge_assist/controllers/login_controller.dart';
import 'package:bridge_assist/utils/Constants.dart';
import 'package:bridge_assist/views/screens/login/login_screen.dart';
import 'package:bridge_assist/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  LoginController loginController = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CopyrightBar(), // fond bleu très clair
      backgroundColor: const Color(0xfff3f6fd), // fond bleu très clair
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: loginController.registerKey,
            child: Column(
              children: [
                // ---- ICON TOP ----
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: primaryColor),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    SizedBox(width: 50),
                    SizedBox(
                      width: 140,
                      height: 70,

                      child: Image.asset('assets/images/logobrige.png'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ---- TITLE ----
                const Text(
                  "Inscription",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 8),
                Text(
                  "Inscrivez-vous pour continuer",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),

                const SizedBox(height: 40),
                Obx(() {
                  return Container(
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
                    child: DropdownButtonFormField<int>(
                      isExpanded: true,
                      hint: Text("Selectionner une compagnie"),
                      value: loginController.company.value == 0
                          ? null
                          : loginController.company.value,
                      items: loginController.companies.map((company) {
                        return DropdownMenuItem<int>(
                          value: company.cmpId,
                          child: Text(company.cmpNom),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          loginController.company.value = val;
                        }
                      },
                      validator: (value) {
                        if (value == null || value == 0) {
                          return "Une compagnie est requise";
                        }
                      },
                    ),
                  );
                }),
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
                  child: TextFormField(
                    controller: loginController.lastnameController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      labelText: "Nom",
                      hintText: "Entrez votre nom",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Le nom est requis";
                      }
                      return null;
                    },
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
                  child: TextFormField(
                    controller: loginController.firstnameController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      labelText: "Prénom",
                      hintText: "Entrez votre Prénom",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Un prénom est requis";
                      }
                      return null;
                    },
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
                  child: TextFormField(
                    controller: loginController.matriculeController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      labelText: "Matricule",
                      hintText: "Entrez votre matricule",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "le matricule est requis";
                      }
                      return null;
                    },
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
                  child: TextFormField(
                    controller: loginController.mobileController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      labelText: "Téléphone",
                      hintText: "Entrez votre numéro de téléphone",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "le numéro de téléphone est requis";
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),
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
                    controller: loginController.emailRegisterController,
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
                      controller: loginController.passwordRegisterController,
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
                            loginController.passwordRegisterController.text) {
                          return "la confirmation ne correspond pas au mot de passe";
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
                        fontSize: MediaQuery.sizeOf(context).height * 0.025,
                      ),
                    ),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.015),
                    Obx(
                      () => Container(
                        height: MediaQuery.sizeOf(context).height * 0.035,
                        width: MediaQuery.sizeOf(context).height * 0.035,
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
                        print(
                          "mot de passe : ${loginController.passwordRegisterController.text} and confirm ${loginController.confirmController.text}",
                        );
                        if (loginController.registerKey.currentState!
                            .validate()) {
                          // Envoie les données ou fais une action

                          loginController.register();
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
                        "S'inscrire",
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
                    const Text("Vous avez deja un compte ?"),
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text(
                        "Se connecter",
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
