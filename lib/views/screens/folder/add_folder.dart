import 'dart:convert';

import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/controllers/home_controller.dart';
import 'package:blink_solution/controllers/location_controller.dart';
import 'package:blink_solution/models/item.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/utils/osmmap.dart';
import 'package:blink_solution/views/widgets/Copyright_bar.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class AddFolderScreen extends StatelessWidget {
  AddFolderScreen({super.key});
  HomeController homeController = Get.find<HomeController>();
  FolderController folderController = Get.find<FolderController>();
  LocationController locationController = Get.put(LocationController());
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
        padding: EdgeInsetsGeometry.all(12),
        child: SingleChildScrollView(
          child: Form(
            key: folderController.formKey,
            child: Column(
              children: [
                SizedBox(height: 5),

                Text(
                  "Déclaration de sinistre",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 20),
                Obx(() {
                  if (locationController.issearching.value) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: primaryColor),
                          SizedBox(height: 12), // espace entre les deux
                          Text(
                            "Recherche de position...",
                            style: TextStyle(fontSize: 16, color: primaryColor),
                          ),
                        ],
                      ),
                    );
                  }
                  return Column(
                    children: [
                      /*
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
                          child: DropdownButtonFormField2<String>(
                            isExpanded: true,
                            hint: Text("Selectionner la willaya de l'adresse"),
                            value: folderController.adressewilaya.value.isEmpty
                                ? null
                                : folderController.adressewilaya.value,
                            items: folderController.willayas.map((willaya) {
                              return DropdownMenuItem<String>(
                                value: willaya.id,
                                child: Text(willaya.name),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                folderController.adressewilaya.value = val;
                              }
                            },

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'La willaya adresse est requise';
                              }
                              return null;
                            },
                            dropdownSearchData: DropdownSearchData(
                              searchController:
                                  folderController.adressewilayaController,
                              searchInnerWidgetHeight: 50,
                              searchInnerWidget: Padding(
                                padding: const EdgeInsets.all(8),
                                child: TextFormField(
                                  controller:
                                      folderController.adressewilayaController,
                                  decoration: const InputDecoration(
                                    hintText: 'Rechercher une wilaya...',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              searchMatchFn: (item, searchValue) {
                                final wilaya = folderController.willayas
                                    .firstWhere((w) => w.id == item.value);

                                return wilaya.name.toLowerCase().contains(
                                  searchValue.toLowerCase(),
                                );
                              },
                            ),

                            onMenuStateChange: (isOpen) {
                              if (!isOpen) {
                                folderController.adressewilayaController
                                    .clear();
                              }
                            },
                          ),
                        );
                      }),
                      */
                      SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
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
                                readOnly: true,
                                controller:
                                    locationController.adresseController,
                                decoration: InputDecoration(
                                  labelText: 'Adresse',
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.always,
                                  border: InputBorder.none,
                                ),
                                keyboardType: TextInputType.text,

                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Le lieu est requis';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              // couleur du bouton
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  2,
                                ), // coins arrondis
                              ),
                            ),
                            onPressed: () {
                              Get.to(() => OSMMapPage())!.then((_) {
                                if (locationController.locationStatue == 0) {
                                  locationController.destinationlocation =
                                      locationController
                                          .selectedDestinnation
                                          .value;
                                  locationController
                                          .selectedDestinnation
                                          .value =
                                      null;
                                } else {
                                  locationController.accidentlocation =
                                      locationController.selectedLocation.value;
                                  locationController.selectedLocation.value =
                                      null;
                                }
                              });

                              locationController.locationStatue = 1;
                            },
                            child: Icon(Icons.location_on, color: primaryColor),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),
                      /*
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
                          child: DropdownButtonFormField2<String>(
                            isExpanded: true,
                            hint: Text(
                              "Selectionner la willaya de destination",
                            ),
                            value:
                                folderController
                                    .destinnationwilaya
                                    .value
                                    .isEmpty
                                ? null
                                : folderController.destinnationwilaya.value,
                            items: folderController.willayas.map((willaya) {
                              return DropdownMenuItem<String>(
                                value: willaya.id,
                                child: Text(willaya.name),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                folderController.destinnationwilaya.value = val;
                              }
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'La willaya de destination est requise';
                              }
                              return null;
                            },
                            dropdownSearchData: DropdownSearchData(
                              searchController:
                                  folderController.destinationwilayaController,
                              searchInnerWidgetHeight: 50,
                              searchInnerWidget: Padding(
                                padding: const EdgeInsets.all(8),
                                child: TextFormField(
                                  controller: folderController
                                      .destinationwilayaController,
                                  decoration: const InputDecoration(
                                    hintText: 'Rechercher une wilaya...',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              searchMatchFn: (item, searchValue) {
                                final wilaya = folderController.willayas
                                    .firstWhere((w) => w.id == item.value);

                                return wilaya.name.toLowerCase().contains(
                                  searchValue.toLowerCase(),
                                );
                              },
                            ),

                            onMenuStateChange: (isOpen) {
                              if (!isOpen) {
                                folderController.destinationwilayaController
                                    .clear();
                              }
                            },
                          ),
                        );
                      }),
                      
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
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
                                readOnly: true,
                                controller:
                                    locationController.destinnationController,
                                decoration: InputDecoration(
                                  labelText: 'Destination',
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.always,
                                  border: InputBorder.none,
                                ),
                                keyboardType: TextInputType.text,

                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'La destination est requise';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              // couleur du bouton
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  2,
                                ), // coins arrondis
                              ),
                            ),
                            onPressed: () {
                              Get.to(() => OSMMapPage())!.then((_) {
                                if (locationController.locationStatue == 0) {
                                  locationController.destinationlocation =
                                      locationController
                                          .selectedDestinnation
                                          .value;
                                  locationController
                                          .selectedDestinnation
                                          .value =
                                      null;
                                } else {
                                  locationController.accidentlocation =
                                      locationController.selectedLocation.value;
                                  locationController.selectedLocation.value =
                                      null;
                                }
                              });
                              locationController.locationStatue = 0;
                            },
                            child: Icon(Icons.location_on, color: primaryColor),
                          ),
                        ],
                      )
                      */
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
                          controller: folderController.remarkController,
                          decoration: InputDecoration(
                            labelText: 'Remarque',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: InputBorder.none,
                          ),
                          keyboardType: TextInputType.text,
                        ),
                      ),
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
                          child: DropdownButtonFormField<String>(
                            isExpanded: true,
                            hint: Text("Selectionner la nature de l'accident"),
                            value: folderController.selectednature.value.isEmpty
                                ? null
                                : folderController.selectednature.value,
                            items: folderController.natureList.map((nature) {
                              return DropdownMenuItem<String>(
                                value: nature.id,
                                child: Text(nature.name),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                folderController.selectednature.value = val;
                                folderController.findListItemPanne();
                              }
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'La nature est requise';
                              }
                              return null;
                            },
                          ),
                        );
                      }),

                      SizedBox(height: 20),

                      Obx(() {
                        if (folderController.panneList.isEmpty) {
                          return SizedBox.shrink();
                        }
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
                          child: DropdownButtonFormField<String>(
                            isExpanded: true,
                            hint: Text("Selectionner la panne"),
                            value: folderController.selectedpanne.value.isEmpty
                                ? null
                                : folderController.selectedpanne.value,
                            items: folderController.panneList.map((panne) {
                              return DropdownMenuItem<String>(
                                value: panne.name,
                                child: Text(panne.name),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                folderController.selectedpanne.value = val;
                              }
                            },
                          ),
                        );
                      }),
                      SizedBox(height: 20),

                      /*
                      Obx(() {
                        if (folderController.items.isEmpty) {
                          return SizedBox.shrink();
                        }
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
                          child: MultiSelectDialogField<ItemModel>(
                            items: folderController.items
                                .map(
                                  (item) => MultiSelectItem<ItemModel>(
                                    item,
                                    item.itemDesc,
                                  ),
                                )
                                .toList(),

                            title: Text(
                              "Sélectionner des éléments",
                              style: TextStyle(fontSize: 15),
                            ),
                            buttonText: Text("Sélectionner des éléments"),

                            searchable: true, // 🔍 Active la barre de recherche
                            listType: MultiSelectListType.LIST,

                            onConfirm: (values) {
                              folderController.selectedItems = values;
                            },

                            chipDisplay: MultiSelectChipDisplay(
                              chipColor: primaryColor,
                              textStyle: TextStyle(color: Colors.white),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Veuillez sélectionner au moins un élément';
                              }
                              return null;
                            },
                          ),
                        );
                      }),
                      */
                      Obx(
                        () => Text(
                          "Nombre d'images : ${folderController.fold.value}",
                          style: TextStyle(color: primaryColor),
                        ),
                      ),
                      SizedBox(height: 20),
                      Obx(() {
                        if (folderController.files.isEmpty) {
                          return SizedBox.shrink();
                        }
                        return Container(
                          height: MediaQuery.sizeOf(context).height * 0.1,
                          width: MediaQuery.sizeOf(context).width,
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
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: folderController.files.length,
                            itemBuilder: (context, index) {
                              final file = folderController.files[index];
                              return Container(
                                margin: EdgeInsets.symmetric(horizontal: 8),
                                child: Image.memory(
                                  base64Decode(file.file),
                                  width: 150,
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          ),
                        );
                      }),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              // Trigger OCR processing here
                              folderController.addimage(0);
                            },
                            child: Icon(
                              Icons.photo_camera,
                              color: primaryColor,
                              size: 30,
                            ),
                          ),
                          SizedBox(width: 20),
                          ElevatedButton(
                            onPressed: () => folderController.addimage(1),
                            child: Icon(
                              Icons.upload,
                              color: primaryColor,
                              size: 30,
                            ),
                          ),
                        ],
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
                              if (folderController.formKey.currentState!
                                  .validate()) {
                                // Envoie les données ou fais une action

                                folderController.addFolder(
                                  locationController.accidentlocation!.latitude
                                      .toString(),
                                  locationController.accidentlocation!.longitude
                                      .toString(),
                                  locationController.address.value,
                                );
                              } else {
                                if (!Get.isSnackbarOpen) {
                                  Get.snackbar(
                                    'Erreur',
                                    'Veuillez remplir tous les champs obligatoires.',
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
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
