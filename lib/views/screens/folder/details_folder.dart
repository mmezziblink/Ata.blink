import 'package:bridge_assist/controllers/folder_controller.dart';
import 'package:bridge_assist/controllers/home_controller.dart';
import 'package:bridge_assist/utils/constants.dart';
import 'package:bridge_assist/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailsFolder extends StatelessWidget {
  DetailsFolder({super.key});
  HomeController homeController = Get.find<HomeController>();
  FolderController folderController = Get.find<FolderController>();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: CopyrightBar(),
      backgroundColor: const Color(0xfff3f6fd),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryColor, size: 25),
          onPressed: () => {Get.back()},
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
          return Image.asset('assets/images/logobrige.png', height: 30);
        }),
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          await folderController.findOne(folderController.folder!.numDossier);
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Obx(() {
              if (folderController.isfolderloading.value) {
                return Center(
                  child: CircularProgressIndicator(color: primaryColor),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Center(child: _buildMainInfoCard(context)),

                  const SizedBox(height: 20),

                  // ------------------------------------------
                  // 🔵 TITRE DÉTAILS
                  // ------------------------------------------
                  const Text(
                    "Détails :",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const Divider(height: 20),
                  const SizedBox(height: 12),

                  // ------------------------------------------
                  // 🔵 CARD 2 — Détails complets
                  // ------------------------------------------
                  _buildDetailsCard(context),

                  const SizedBox(height: 20),

                  Column(
                    children: [
                      Obx(() {
                        if (folderController.folderstatus.value != "5") {
                          return SizedBox.shrink();
                        }
                        if (folderController.istracking.value) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: primaryColor,
                            ),
                          );
                        }
                        return Center(
                          child: ElevatedButton(
                            onPressed: () async {
                              bool permisson = await folderController
                                  .requestLocationPermission();
                              if (permisson) {
                                folderController.track(
                                  folderController.folder!.numDossier,
                                  1,
                                );
                              }
                            },
                            child: Text(
                              "Tracking",
                              style: TextStyle(color: primaryColor),
                            ),
                          ),
                        );
                      }),

                      SizedBox(height: 10),
                    ],
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildMainInfoCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Center(
            child: Text(
              "Factures :",
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(height: 10),

          _richRow("Montant :", "${folderController.folder!.montantCmp} DA"),
          _richRow(
            "Montant qui reste:",
            "${folderController.folder!.montantRest} DA",
          ),
          _richRow("Numéro Dossier:", folderController.folder!.numDossier),

          const Divider(height: 32),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Statut:",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              Obx(
                () => Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 14,
                  ),
                  decoration: BoxDecoration(
                    color: folderController.folderstatus.value == "5"
                        ? Colors.blue
                        : folderController.getStatusColor(
                            folderController.folder!.statusLabel,
                          ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    folderController.folderstatus.value == "5"
                        ? "En déplacement"
                        : folderController.folder!.statusLabel,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🔵 UI — Deuxième carte : détails
  Widget _buildDetailsCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _detail("Lieu de Sinistre:", folderController.folder!.lieuSinistre),
          _detail(
            "Lieu d'évacuation:",
            folderController.folder!.lieuEvacuation,
          ),
          _detail("Assureur:", folderController.folder!.assureur),
          _detail(
            "Formule:",
            folderController.folder!.formule,
            valueColor: Colors.blue,
          ),
          _detail("Souscripteur:", folderController.folder!.souscripteur),
          _detail("Police:", folderController.folder!.police),
          _detail("Matricule:", folderController.folder!.matricule),
          _detail("Téléphone:", folderController.folder!.telephone1),
          _detail("Marque:", folderController.folder!.marqueVeh),
          _detail("Modèle:", folderController.folder!.modelVeh),

          _detail(
            "Distance:",
            "${folderController.folder!.distanceKm.toString()} km",
          ),
          _detail(
            "Date de Déclaration:",
            folderController.formateddate(
              folderController.folder!.dateDeclaration,
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------
  // 🔧 Helpers UI
  // ------------------------------------

  Widget _richRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 15)),
          const SizedBox(width: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _detail(
    String label,
    String value, {
    Color valueColor = Colors.black,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 16, color: Colors.black),
          children: [
            TextSpan(text: "$label "),
            TextSpan(
              text: value,
              style: TextStyle(fontWeight: FontWeight.bold, color: valueColor),
            ),
          ],
        ),
      ),
    );
  }
}
