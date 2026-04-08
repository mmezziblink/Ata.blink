import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/controllers/navigation_controller.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/views/screens/folder/add_folder.dart';
import 'package:blink_solution/views/screens/folder/folders_screen.dart';
import 'package:blink_solution/views/screens/folder/tracking_screen.dart';
import 'package:blink_solution/views/screens/ocr_screen.dart';
import 'package:blink_solution/views/widgets/CallButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  NavigationController navigationController = Get.find<NavigationController>();
  FolderController folderController = Get.find<FolderController>();

  @override
  Widget build(BuildContext context) {
    // bleu B-link

    return RefreshIndicator(
      color: primaryColor,
      onRefresh: () async {
        await folderController.findContractActive();
      },
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Obx(() {
          if (folderController.isloading.value) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(
                child: CircularProgressIndicator(color: primaryColor),
              ),
            );
          }
          if (!folderController.isContract.value &&
              folderController.refcode.value.isNotEmpty) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Votre contrat référence ${folderController.refcode.value} est en attente de validation.",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => folderController.showSOS(),
                    child: Text("S.O.S", style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            );
          }

          if (!folderController.isContract.value &&
              folderController.refcode.value.isEmpty) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Auncun contrat actif",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => Get.to(() => OcrScreen()),
                      child: Text(
                        "Valider le contrat",
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        onPressed: () => folderController.showSOS(),
                        child: Text(
                          "S.O.S",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 20),
                // ==== HEADER PROFILE ====
                InkWell(
                  onTap: () => Get.dialog(
                    AlertDialog(
                      title: Text(
                        "Détails du contrat",
                        style: TextStyle(color: primaryColor),
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          infoLine(
                            label: "Reference",
                            value: folderController.contract!.contratReference!,
                          ),
                          infoLine(
                            label: "Date d'effet",
                            value: folderController.formateddate(
                              folderController.contract!.effetDate,
                            ),
                          ),
                          infoLine(
                            label: "Date d'expiration",
                            value: folderController.formateddate(
                              folderController.contract!.expirationDate,
                            ),
                          ),
                          infoLine(
                            label: "Formule",
                            value: folderController.contract!.formule!,
                          ),
                          infoLine(
                            label: "Compagnie",
                            value: folderController.contract!.company.cmpNom,
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Get.back(); // Ferme le dialogue
                            // Va à l'onglet des dossiers
                          },
                          child: Text(
                            'OK',
                            style: TextStyle(color: primaryColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.green.shade800,
                            child: Text(
                              folderController.username.value,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          /*
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            height: 18,
                            width: 18,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        */
                        ],
                      ),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.6,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(
                              () => Text(
                                folderController.fullname.value,
                                softWrap: true,
                                maxLines: null,
                                overflow: TextOverflow.visible,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                            ),
                            Text(
                              "Code : ${folderController.contract!.contratReference}",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.10),
                SizedBox(
                  width: 230,
                  child: ElevatedButton(
                    onPressed: () async {
                      final hasPermission = await folderController
                          .requestLocationPermission();
                      // Envoie les données ou fais une action
                      if (hasPermission) {
                        Get.to(() => AddFolderScreen())!.then((_) {
                          folderController.clearfields();
                        });
                      }

                      // Ferme l'écran actuel
                    },
                    child: Row(
                      children: [
                        Icon(Icons.add, color: primaryColor, size: 30),
                        SizedBox(width: 10),
                        Text(
                          "Déclaration sinistre",
                          style: TextStyle(color: primaryColor),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // ==== CARTE : DOSSIERS ====
                Center(
                  child: menuCard(
                    title: "Mes Dossiers",
                    subtitle:
                        "Ce menu regroupe les documents du traitement des demandes, de la prise en charge à l'exécution des services",
                    icon: Icons.folder,
                    count: folderController.count.value.toString(),
                    onPressed: () {
                      navigationController.changeTab(1);
                    },
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.09),
                Center(
                  child: ElevatedButton(
                    onPressed: () => folderController.showSOS(),
                    child: Text("S.O.S", style: TextStyle(color: Colors.red)),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          );
        }),
      ),

      // ==== BOTTOM NAVIGATION ====
    );
  }

  // ==== WIDGET POUR LES CARTES ====
  Widget menuCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String count,
    required VoidCallback onPressed, // 👈 ajout du callback
  }) {
    return InkWell(
      onTap: onPressed, // 👈 appel de la fonction
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Icon(icon, color: primaryColor, size: 40)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        count,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoLine({
    required String label,
    required String value,
    bool highlight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ", style: const TextStyle(fontSize: 14)),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: highlight ? Colors.blue : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCallButton(String number) {
    return TextButton.icon(
      onPressed: () => folderController.callNumber(number),
      icon: const Icon(Icons.phone, color: primaryColor),
      label: Text(
        number,
        style: const TextStyle(
          fontSize: 16,
          color: primaryColor,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
