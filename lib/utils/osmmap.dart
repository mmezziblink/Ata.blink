import 'dart:math';

import 'package:bridge_assist/controllers/home_controller.dart';
import 'package:bridge_assist/controllers/location_controller.dart';
import 'package:bridge_assist/utils/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_dragmarker/flutter_map_dragmarker.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class OSMMapPage extends StatelessWidget {
  LatLng? selectedPosition;

  OSMMapPage({super.key});
  LocationController locationController = Get.find<LocationController>();
  HomeController homeController = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              height: 30,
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

      body: Stack(
        children: [
          Obx(() {
            return FlutterMap(
              mapController: locationController.mapController,
              options: MapOptions(
                initialCenter: LatLng(36.7538, 3.0588),
                initialZoom: 13.0,
                onTap: (tapPosition, point) {
                  if (locationController.locationStatue == 0) {
                    locationController.selectedDestinnation.value = point;
                    locationController.updatedDestinnation(point);
                  } else {
                    locationController.selectedLocation.value = point;
                    locationController.updateAddress(point);
                  }
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: ['a', 'b', 'c'],
                ),
                if (locationController.selectedLocation.value != null ||
                    locationController.selectedDestinnation.value != null)
                  DragMarkerWidget(
                    marker: DragMarker(
                      point: locationController.locationStatue == 0
                          ? locationController.selectedDestinnation.value!
                          : locationController.selectedLocation.value!,
                      size: Size(40, 40),
                      builder: (context, animationController, constraints) =>
                          Icon(Icons.location_on, color: Colors.red, size: 60),
                      onDragEnd: (dragEndDetails, newPoint) {
                        print('localization drag : $newPoint');

                        if (locationController.locationStatue == 0) {
                          locationController.selectedDestinnation.value =
                              newPoint;
                          locationController.updatedDestinnation(newPoint);
                        } else {
                          locationController.selectedLocation.value = newPoint;
                          locationController.updateAddress(newPoint);
                        }
                      },
                    ),

                    mapController: locationController.mapController,
                    mapCamera: locationController.mapController.camera,
                  ),
              ],
            );
          }),
          Obx(() {
            if (locationController.selectedLocation.value != null ||
                locationController.selectedDestinnation.value != null) {
              return Positioned(
                bottom: 20,
                left: 20,
                right: 80,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            locationController.locationStatue == 0
                                ? 'Latitude: ${locationController.selectedDestinnation.value!.latitude.toStringAsFixed(6)}\nLongitude: ${locationController.selectedDestinnation.value!.longitude.toStringAsFixed(6)}'
                                : 'Latitude: ${locationController.selectedLocation.value!.latitude.toStringAsFixed(6)}\nLongitude: ${locationController.selectedLocation.value!.longitude.toStringAsFixed(6)}',

                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Adresse: ${locationController.locationStatue == 0 ? locationController.destination.value : locationController.address.value}',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Get.back();
                            },
                            child: Text(
                              "Valider addresse",
                              style: TextStyle(color: primaryColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return SizedBox.shrink();
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.my_location),
        onPressed: () {
          locationController.determinePosition();
        },
      ),
    );
  }
}
