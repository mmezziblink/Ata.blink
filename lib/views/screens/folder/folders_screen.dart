import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class FoldersScreen extends StatelessWidget {
  FoldersScreen({super.key});
  FolderController folderController = Get.find<FolderController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xfff3f6fd),

      // BODY
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          child: Column(
            children: [
              SizedBox(height: 20),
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
                  child: DropdownButton<String>(
                    isExpanded: true,
                    hint: Text("Selectionner un status"),
                    value: folderController.selectedStatus.value.isEmpty
                        ? null
                        : folderController.selectedStatus.value,
                    items: folderController.status.entries.map((status) {
                      return DropdownMenuItem<String>(
                        value: status.key,
                        child: Text(status.value),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        folderController.selectedStatus.value = val;
                        folderController.findFolders();
                      }
                    },
                  ),
                );
              }),

              const SizedBox(height: 20),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.66,
                child: Obx(() {
                  if (folderController.isfolderloading.value) {
                    return Center(
                      child: CircularProgressIndicator(color: primaryColor),
                    );
                  }

                  if (folderController.folders.isEmpty) {
                    return RefreshIndicator(
                      color: primaryColor,
                      onRefresh: () async {
                        await folderController.findFolders();
                      },
                      child: ListView(
                        physics:
                            AlwaysScrollableScrollPhysics(), // 👈 OBLIGATOIRE
                        children: [
                          Center(child: Text("Auncun dossiers trouvé")),
                        ],
                      ),
                    );
                  }
                  return Column(
                    children: [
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
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Rechercher un numéro de dossier",

                            prefixIcon: Icon(Icons.search),
                          ),
                          onChanged: (value) {
                            folderController.applyFilters(value);
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(
                        child: RefreshIndicator(
                          color: primaryColor,
                          onRefresh: () async {
                            await folderController.findFolders();
                          },
                          child: ListView.separated(
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 12), // espace entre éléments
                            itemCount: folderController.folders.length,
                            itemBuilder: (context, index) {
                              final folder = folderController.folders[index];
                              return InkWell(
                                onTap: () {
                                  folderController.detailFolder(folder);
                                },
                                child: Card(
                                  color: whiteColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Header montant + badge
                                        Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Montant : ",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                      ),
                                                    ),

                                                    Text(
                                                      folder.montantCmp
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Montant restant : ",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                      ),
                                                    ),

                                                    Text(
                                                      folder.montantRest
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 15,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Spacer(),
                                            // Badge PEC envoyée
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Obx(() {
                                                  final isExpanded =
                                                      folderController
                                                          .expandedCards[index];
                                                  return IconButton(
                                                    onPressed: () {
                                                      folderController
                                                          .toggleCard(index);
                                                    },
                                                    icon: isExpanded
                                                        ? Icon(
                                                            Icons.expand_less,
                                                          )
                                                        : Icon(
                                                            Icons.expand_more,
                                                          ),
                                                  );
                                                }),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 6,
                                                        vertical: 6,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: folder.status == "5"
                                                        ? Colors.blue
                                                        : folderController
                                                              .getStatusColor(
                                                                folder
                                                                    .statusLabel,
                                                              ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          30,
                                                        ),
                                                  ),
                                                  child: Text(
                                                    folder.status == "5"
                                                        ? "En déplacement"
                                                        : folder.statusLabel,
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),

                                        infoLine(
                                          label: "Modèle",
                                          value: folder.modelVeh,
                                        ),
                                        infoLine(
                                          label: "Lieu de Sinistre",
                                          value: folder.lieuSinistre,
                                        ),
                                        infoLine(
                                          label: "Lieu d’évacuation",
                                          value: folder.lieuEvacuation,
                                        ),
                                        infoLine(
                                          label: "Numéro Dossier",
                                          value: folder.numDossier,
                                        ),
                                        infoLine(
                                          label: "Date de Déclaration",
                                          value: folderController.formateddate(
                                            folder.dateDeclaration,
                                          ),
                                        ),
                                        if (folder.status == "5")
                                          Column(
                                            children: [
                                              Obx(() {
                                                if (folderController
                                                    .istracking
                                                    .value) {
                                                  return Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                          color: primaryColor,
                                                        ),
                                                  );
                                                }
                                                return Center(
                                                  child: ElevatedButton(
                                                    onPressed: () async {
                                                      bool permisson =
                                                          await folderController
                                                              .requestLocationPermission();
                                                      if (permisson) {
                                                        folderController.track(
                                                          folder.numDossier,
                                                          0,
                                                        );
                                                      }
                                                    },
                                                    child: Text(
                                                      "Tracking",
                                                      style: TextStyle(
                                                        color: primaryColor,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }),

                                              SizedBox(height: 10),
                                            ],
                                          ),

                                        Obx(() {
                                          final isExpanded = folderController
                                              .expandedCards[index];
                                          if (!isExpanded) {
                                            return SizedBox();
                                          }
                                          return Column(
                                            children: [
                                              const Divider(height: 30),

                                              infoLine(
                                                label: "Assureur",
                                                value: folder.assureur,
                                              ),
                                              infoLine(
                                                label: "Souscripteur",
                                                value: folder.souscripteur,
                                              ),
                                              infoLine(
                                                label: "Formule",
                                                value: folder.formule,
                                                highlight: true,
                                              ),
                                              infoLine(
                                                label: "Police",
                                                value: folder.police,
                                              ),
                                              infoLine(
                                                label: "Matricule",
                                                value: folder.matricule,
                                              ),
                                              infoLine(
                                                label: "Téléphone",
                                                value: folder.telephone1,
                                              ),
                                              infoLine(
                                                label: "Marque",
                                                value: folder.modelVeh,
                                              ),

                                              infoLine(
                                                label: "Distance",
                                                value:
                                                    "${folder.distanceKm.toString()} km",
                                              ),
                                            ],
                                          );
                                        }),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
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
}
