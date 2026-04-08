import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/controllers/home_controller.dart';
import 'package:blink_solution/controllers/navigation_controller.dart';
import 'package:blink_solution/models/folder.dart';
import 'package:blink_solution/utils/Constants.dart';
import 'package:blink_solution/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class OcrScreen extends StatelessWidget {
  OcrScreen({super.key});

  FolderController folderController = Get.find<FolderController>();
  HomeController homeController = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CopyrightBar(),

      backgroundColor: const Color(0xfff3f6fd),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: Obx(
          () => IconButton(
            icon: Icon(Icons.arrow_back, color: primaryColor, size: 25),
            onPressed: folderController.issaving.value
                ? null
                : () => Get.back(),
          ),
        ),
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
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              Obx(() {
                return DropdownButtonFormField<String>(
                  isExpanded: true,
                  hint: Text("Selectionner un document"),
                  value: folderController.document.value.isEmpty
                      ? null
                      : folderController.document.value,
                  items: folderController.documentTypes.map((doc) {
                    return DropdownMenuItem<String>(
                      value: doc,
                      child: Text(doc),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      folderController.document.value = val;
                    }
                  },

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le document est requis';
                    }
                    return null;
                  },
                );
              }),
              SizedBox(height: 20),
              Obx(() {
                if (folderController.document.value.isEmpty) {
                  return SizedBox.shrink();
                }
                return Form(
                  key: folderController.contratKey,
                  child: Column(
                    children: [
                      Obx(() {
                        if (folderController.isscanning.value) {
                          return Center(
                            child: Column(
                              children: [
                                CircularProgressIndicator(color: primaryColor),
                                Text(
                                  'Traitement en cours...',
                                  style: TextStyle(color: primaryColor),
                                ),
                              ],
                            ),
                          );
                        }
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                // Trigger OCR processing here
                                folderController.pickImage();
                              },
                              child: Icon(
                                Icons.photo_camera,
                                color: primaryColor,
                                size: 30,
                              ),
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () => folderController.uploadimage(),
                              child: Icon(
                                Icons.upload,
                                color: primaryColor,
                                size: 30,
                              ),
                            ),
                          ],
                        );
                      }),

                      SizedBox(height: 20),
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
                          controller: folderController.refCodeController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Référence code",
                            hintText: "Entrez votre référence code",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.fullnameController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Nom complet",
                            hintText: "Entrez votre nom complet",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "téléphone",
                            hintText: "Entrez votre téléphone",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.effetDateController,
                          inputFormatters: [folderController.dateMaskFormatter],
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Date d'effet",
                            hintText: "Entrez la date d'effet",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.expDateController,
                          inputFormatters: [folderController.dateMaskFormatter],
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Date d'expiration",
                            hintText: "Entrez la date d'expiration",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.contratmarqueController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Marque du véhicule",
                            hintText: "Entrez la marque du véhicule",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller:
                              folderController.contratmatriculeController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Matricule",
                            hintText: "Entrez le matricule",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.chassisController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Chassis",
                            hintText: "Entrez le chassis",
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
                          controller: folderController.optionController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            labelText: "Formule",
                            hintText: "Entrez la formule",
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: Obx(() {
                          if (folderController.issaving.value) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: primaryColor,
                              ),
                            );
                          }
                          return ElevatedButton(
                            onPressed: () {
                              if (folderController.imagePath.isNotEmpty) {
                                // Envoie les données ou fais une action

                                folderController.createContrat();
                              } else {
                                if (!Get.isSnackbarOpen) {
                                  Get.snackbar(
                                    'Erreur',
                                    'Veuillez selectionner une image',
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
                            child: Text(
                              "Enregistrer",
                              style: TextStyle(color: whiteColor, fontSize: 18),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
