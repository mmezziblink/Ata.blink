import 'package:blink_solution/utils/osmmap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class LocationController extends GetxController {
  late final MapCamera mapCamera;
  RxBool issearching = false.obs;
  int locationStatue = 0;
  @override
  Future<void> onInit() async {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      destinnationController.clear();
      getPosition();
    });
  }

  RxList<String> willayas = <String>[
    "ALGER",
    "ORAN",
    "CONSTANTINE",
    "TLEMCEN",
  ].obs;
  RxString adressewilaya = ''.obs;
  RxString destinnationwilaya = ''.obs;

  TextEditingController adresseController = TextEditingController();
  TextEditingController destinnationController = TextEditingController();

  var selectedLocation = Rxn<LatLng>(); // Rxn permet une valeur nullable
  var selectedDestinnation = Rxn<LatLng>();

  LatLng? accidentlocation;
  LatLng? destinationlocation;
  var address = ''.obs;
  var destination = ''.obs;
  MapController mapController = MapController();

  Future<void> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Vérifie si le service de localisation est activé
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    if (locationStatue == 0) {
      selectedDestinnation.value = LatLng(
        position.latitude,
        position.longitude,
      );
      mapController.move(selectedDestinnation.value!, 15.0);

      await updatedDestinnation(selectedDestinnation.value!);
    } else {
      selectedLocation.value = LatLng(position.latitude, position.longitude);
      mapController.move(selectedLocation.value!, 15.0);
      await updateAddress(selectedLocation.value!);
    }
  }

  Future<void> getPosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    issearching.value = true;
    try {
      // Vérifie si le service de localisation est activé
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return Future.error('Location services are disabled.');
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return Future.error('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return Future.error('Location permissions are permanently denied.');
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      accidentlocation = LatLng(position.latitude, position.longitude);

      await updateAddress(accidentlocation!);
    } catch (e) {
      print("erreur location : $e");
      adresseController.text = "addresse introuvable";
    } finally {
      issearching.value = false;
    }
  }

  void openMap() async {
    Get.to(() => OSMMapPage());
  }

  Future<void> updateAddress(LatLng location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        address.value =
            "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
        adresseController.text = address.value;
      }
    } catch (e) {
      address.value = "Adresse introuvable";
      adresseController.text = address.value;
    }
  }

  Future<void> updatedDestinnation(LatLng locattion) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        locattion.latitude,
        locattion.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        destination.value =
            "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";

        destinnationController.text = destination.value;
      }
    } catch (e) {
      destination.value = "Adresse introuvable";
      destinnationController.text = destination.value;
    }
  }

  @override
  Future<void> onClose() async {
    super.onClose();
  }
}
