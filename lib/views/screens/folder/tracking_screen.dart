import 'package:bridge_assist/controllers/folder_controller.dart';
import 'package:bridge_assist/controllers/home_controller.dart';
import 'package:bridge_assist/utils/Constants.dart';
import 'package:bridge_assist/views/widgets/Copyright_bar.dart';

import 'package:bridge_assist/views/widgets/TowTrackingCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackingScreen extends StatelessWidget {
  TrackingScreen({super.key});
  final FolderController folderController = Get.find<FolderController>();
  final HomeController homeController = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CopyrightBar(),
      backgroundColor: const Color(0xfff3f6fd),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryColor, size: 25),
          onPressed: () => {Get.back(), folderController.stopDistanceTimer()},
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

      body: SafeArea(
        child: RefreshIndicator(
          color: primaryColor,
          onRefresh: () async {
            await folderController.tracking();
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween, // haut - milieu - bas
              children: [
                // Icône du camion en haut
                const SizedBox(height: 10),

                // ---------------- TITLE ----------------
                const Text(
                  "Suivi de votre Dépanneur",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 13),

                // ---------------- MAP + ANIMATION ----------------
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: TowTrackingCard(
                    controller: folderController.animationController,
                    distance: folderController.distance,
                    tracking: folderController.istracking,
                  ),
                ),

                const SizedBox(height: 10),

                // ---------------- ESTIMATED TIME ----------------
                Container(
                  width: MediaQuery.sizeOf(context).width,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.lightBlue, width: 1.3),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Temps Restant Estimé:",
                        style: TextStyle(fontSize: 14),
                      ),
                      SizedBox(width: 5),
                      Obx(() {
                        if (folderController.istracking.value) {
                          return CircularProgressIndicator(color: primaryColor);
                        }
                        return Text(
                          "${folderController.tempsRestant.value} min",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // ---------------- DETAILS ----------------
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Détails",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Incident
                      Row(
                        children: [
                          Icon(Icons.warning_amber_rounded, color: Colors.red),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                "Incident :",
                                style: TextStyle(fontSize: 15),
                              ),
                              Text(
                                folderController.panneDesc ?? "Accident",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.access_time),
                        ],
                      ),

                      Divider(height: 30),

                      // Arrival estimate
                      Row(
                        children: [
                          const SizedBox(width: 15),
                          Column(
                            children: [
                              Text(
                                "Arrivée Estimée :",
                                style: TextStyle(fontSize: 15),
                              ),
                              Obx(() {
                                if (folderController.istracking.value) {
                                  return CircularProgressIndicator(
                                    color: primaryColor,
                                  );
                                }
                                return Text(
                                  folderController.arrivalTime.value,
                                  style: TextStyle(fontSize: 15),
                                );
                              }),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.access_time, color: Colors.black87),
                        ],
                      ),
                      Divider(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
