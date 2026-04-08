import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:blink_solution/controllers/navigation_controller.dart';
import 'package:blink_solution/data/repositories/authentification_repository.dart';
import 'package:blink_solution/data/repositories/folder_repository.dart';
import 'package:blink_solution/data/repositories/setup_repository.dart';

import 'package:blink_solution/models/contract.dart';
import 'package:blink_solution/models/data.dart';
import 'package:blink_solution/models/file.dart';
import 'package:blink_solution/models/folder.dart';
import 'package:blink_solution/models/insurancedata.dart';
import 'package:blink_solution/models/item.dart';
import 'package:blink_solution/models/shared.dart';
import 'package:blink_solution/models/user.dart';
import 'package:blink_solution/utils/Constants.dart';
import 'package:blink_solution/utils/app_functions.dart';
import 'package:blink_solution/utils/encryption.dart';
import 'package:blink_solution/views/screens/folder/details_folder.dart';
import 'package:blink_solution/views/screens/folder/folders_screen.dart';
import 'package:blink_solution/views/screens/folder/tracking_screen.dart';
import 'package:blink_solution/views/widgets/CallButton.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:url_launcher/url_launcher.dart';

class FolderController extends GetxController
    with GetSingleTickerProviderStateMixin {
  AuthenticationRepository authentificationRepository =
      AuthenticationRepository.empty();
  FolderRepository folderRepository = FolderRepository.empty();
  SetupRepository setupRepository = SetupRepository.empty();
  Contract? contract;
  RxBool isloading = false.obs;
  RxBool isfolderloading = false.obs;
  RxBool issaving = false.obs;
  RxString selectedStatus = "".obs;
  RxList<Folder> folders = <Folder>[].obs;
  List<Folder> allfolders = <Folder>[];
  RxBool showMore = false.obs;
  RxList<bool> expandedCards = <bool>[].obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> contratKey = GlobalKey<FormState>();
  RxInt count = 0.obs;

  RxBool isContract = false.obs;
  RxBool isscanning = false.obs;
  LatLng? location;
  RxString username = "DZ".obs;
  RxString fullname = "".obs;
  RxInt fold = 0.obs;

  RxString document = "".obs;

  List<String> documentTypes = ["Contrat", "Assistance", "Autre"];

  List<Shared> sharedlist = [];

  Folder? folder;

  RxList<ItemModel> items = <ItemModel>[].obs;

  RxList<Data> willayas = <Data>[].obs;
  RxList<Data> natureList = <Data>[].obs;
  RxList<Data> panneList = <Data>[].obs;

  InsuranceData? insuranceData;
  RxString folderstatus = "".obs;

  RxString selectednature = "".obs;

  RxString selectedpanne = "".obs;

  RxString selecteditem = "".obs;

  RxString adressewilaya = ''.obs;
  RxString destinnationwilaya = ''.obs;

  RxBool keys = false.obs;

  final dateMaskFormatter = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {'#': RegExp(r'[0-9]')},
  );

  TextEditingController fullnameController = TextEditingController();
  TextEditingController refCodeController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController effetDateController = TextEditingController();
  TextEditingController expDateController = TextEditingController();
  TextEditingController contratmarqueController = TextEditingController();
  TextEditingController contratmatriculeController = TextEditingController();
  TextEditingController chassisController = TextEditingController();
  TextEditingController optionController = TextEditingController();

  TextEditingController adressewilayaController = TextEditingController();
  TextEditingController destinationwilayaController = TextEditingController();

  TextEditingController remarkController = TextEditingController();

  RxMap<String, dynamic> status = <String, dynamic>{}.obs;

  NavigationController navigationController = Get.find<NavigationController>();

  RxList<FileModel> files = <FileModel>[].obs;

  late AnimationController animationController;
  late Animation<double> dashOffset;

  Uint8List imageBytes = Uint8List(0);
  String base64Image = '';

  String base64folder = '';

  RxString imagePath = ''.obs;
  RxString imagefolder = ''.obs;
  File? image;
  String scannedText = '';

  RxBool tracked = false.obs;
  @override
  Future<void> onInit() async {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadData();
      animationController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      );
    });
  }

  Future<bool> requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permission refusée définitivement
      await Geolocator.openAppSettings();
      return false;
    }
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    // GPS désactivé
    if (!serviceEnabled) {
      // GPS désactivé → afficher un dialog
      bool openSettings =
          await Get.dialog(
            AlertDialog(
              title: const Text("GPS désactivé"),
              content: const Text(
                "Le GPS est désactivé. Voulez-vous l'activer pour récupérer votre position ?",
              ),
              actions: [
                TextButton(
                  onPressed: () => Get.back(result: false),
                  child: const Text("Annuler"),
                ),
                TextButton(
                  onPressed: () => Get.back(result: true),
                  child: const Text("Ouvrir les paramètres"),
                ),
              ],
            ),
          ) ??
          false;

      if (openSettings) {
        await Geolocator.openLocationSettings();
      }
      return false;
    }

    return true;
  }

  RxBool istracking = false.obs;

  RxBool isrefCode = false.obs;

  RxInt tempsRestant = 0.obs; // en minutes
  RxDouble distance = 0.0.obs; // en kilomètres
  RxString arrivalTime = "".obs;

  Timer? distanceTimer;
  RxString refcode = ''.obs;
  String? numDossier;
  String? startPoint;

  String? panneDesc;

  Future<void> callNumber(String phoneNumber) async {
    final uri = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      debugPrint('Impossible d’appeler $phoneNumber');
    }
  }

  void startDistanceTimer() {
    distanceTimer = Timer.periodic(const Duration(seconds: 90), (timer) async {
      await tracking();
    });
  }

  void stopDistanceTimer() {
    distanceTimer?.cancel();
  }

  void closeAnimation() {
    animationController.stop();
  }

  void startAnimation() {
    animationController.repeat();
  }

  void clearfields() {
    adressewilaya.value = '';
    destinnationwilaya.value = '';
    selectedItems.clear();
    selectednature.value = '';
    selectedpanne.value = '';
    panneList.clear();
    items.clear();
    fold.value = 0;
    files.clear();
    base64folder = "";
  }

  String calculateArrivalTime(int minutes) {
    final now = DateTime.now();
    final arrival = now.add(Duration(minutes: minutes));

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    return "${twoDigits(arrival.hour)}:${twoDigits(arrival.minute)}";
  }

  List<ItemModel> selectedItems = [];
  String effectdate = "";
  String getInitials(String text) {
    if (text.length < 2) return text.toUpperCase();
    return text.substring(0, 2).toUpperCase();
  }

  void loaduser() async {
    User? user = await AppFunction.getUserFromAccessToken();

    String name = user!.username;

    String firstname = Encryption.decryptText(user.firstName);
    String lastname = Encryption.decryptText(user.lastName);

    username.value = getInitials(name);
    fullname.value = "$firstname $lastname";
  }

  Future<void> refreshfolders() async {
    isfolderloading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    User? user = await AppFunction.getUserFromAccessToken();
    try {
      var response = await authentificationRepository.refreshToken(user);
      if (response != null && response.isNotEmpty) {
        await prefs.setString("token", response);
        await findFolders();
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("echec de refresh token");
      }
    } catch (e) {
      print("erreur refresh folders : $e");
    } finally {
      isfolderloading.value = false;
    }
  }

  void detailFolder(Folder fold) async {
    folder = fold;
    folderstatus.value = folder!.status;
    Get.to(() => DetailsFolder());
  }

  Future<void> refreshcontrat() async {
    isloading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    User? user = await AppFunction.getUserFromAccessToken();
    try {
      var response = await authentificationRepository.refreshToken(user);
      if (response != null && response.isNotEmpty) {
        await prefs.setString("token", response);
        await findContractActive();
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("echec de refresh token");
      }
    } catch (e) {
      print("erreur refresh contrat : $e");
    } finally {
      isloading.value = false;
    }
  }

  Future<void> refreshtracking() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    User? user = await AppFunction.getUserFromAccessToken();
    try {
      var response = await authentificationRepository.refreshToken(user);
      if (response != null && response.isNotEmpty) {
        await prefs.setString("token", response);
        await tracking();
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("echec de refresh token");
      }
    } catch (e) {
      print("erreur refresh tracking : $e");
    }
  }

  Future<void> findContractActive() async {
    isloading.value = true;
    try {
      var response = await folderRepository.findContractActive();
      if (response != null) {
        print("response contract : $response");
        if (response == "401") {
          await refreshcontrat();
        } else {
          if (response["refCode"] != null) {
            refcode.value = response["refCode"];
          } else {
            isContract.value = true;
            contract = Contract.fromJson(response["contract"]);

            effectdate = formateddate(contract!.effetDate);
          }
        }
      } else {
        print("no contract found");
      }
    } catch (e) {
      print("erreur find contract : $e");
    } finally {
      isloading.value = false;
    }
  }

  Future<void> findListWilayaNature() async {
    try {
      var response = await setupRepository.findListWilayaNature();
      if (response != null) {
        for (var willaya in response["wilayaList"]) {
          willayas.add(Data.fromJson(willaya));
        }

        for (var nature in response['natureList']) {
          natureList.add(Data.fromJson(nature));
        }
      } else {
        print("no list setup found");
      }
    } catch (e) {
      print("erreur find list setup : $e");
    } finally {}
  }

  Future<void> findListItemPanne() async {
    try {
      var response = await setupRepository.findListItemPanne(
        contract!.formule!,
        effectdate,
        selectednature.value,
      );
      if (response != null) {
        items.clear();
        panneList.clear();
        for (var item in response["itemsList"]) {
          items.add(ItemModel.fromJson(item));
        }
        if (response['panneTypeList'] != null) {
          for (var panne in response['panneTypeList']) {
            panneList.add(Data.fromJson(panne));
          }
        }
      } else {
        print("no list items found");
      }
    } catch (e) {
      print("erreur find list items : $e");
    }
  }

  Future<void> getlocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    location = LatLng(position.latitude, position.longitude);
  }

  void track(String dossier, int detail) async {
    startAnimation();
    Get.to(() => TrackingScreen())!.then((_) {
      stopDistanceTimer();
      closeAnimation();
    });
    istracking.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? list = prefs.getString("shared_list");
    if (list != null) {
      List<dynamic> sharedJson = jsonDecode(list);
      print("decoded list : $sharedJson");
      sharedlist = sharedJson.map((json) => Shared.fromJson(json)).toList();
      bool exists = sharedlist.any((shar) => shar.numDossier == dossier);
      if (exists) {
        Shared? shared = sharedlist.firstWhere(
          (shar) => shar.numDossier == dossier,
        );

        numDossier = shared.numDossier;
        startPoint = '${shared.latitude},${shared.longitude}';
        panneDesc = shared.panneDesc;
      } else {
        await getlocation();
        numDossier = dossier;
        startPoint = '${location!.latitude},${location!.longitude}';
      }
    } else {
      await getlocation();
      numDossier = dossier;
      startPoint = '${location!.latitude},${location!.longitude}';
    }

    try {
      var response = await folderRepository.tracking(numDossier!, startPoint!);
      if (response != null) {
        if (response == "204") {
          Get.back(closeOverlays: true);
          if (detail == 0) {
            await findFolders();
          } else {
            await findOne(dossier);
          }
        } else {
          tempsRestant.value = response['temps'];
          arrivalTime.value = calculateArrivalTime(tempsRestant.value);
          distance.value = response['distance'].toDouble();
        }
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de position. Veuillez contacter l\'administration.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("no tracking data found");
      }
    } catch (e) {
      print("erreur during tracking: $e");
    } finally {
      startDistanceTimer();
      istracking.value = false;
    }
  }

  void testTracking(double distancekm) {
    tempsRestant.value = 5;
    arrivalTime.value = calculateArrivalTime(tempsRestant.value);
    distance.value = distancekm;
    panneDesc = "Panne de moteur";
    startAnimation();
    Get.to(() => TrackingScreen())!.then((_) {
      closeAnimation();
    });
  }

  void testTrackingwithdistance() {
    tempsRestant.value = 5;
    arrivalTime.value = calculateArrivalTime(tempsRestant.value);
    distance.value = 10.0;
    panneDesc = "Panne de moteur";
    startAnimation();
    Get.to(() => TrackingScreen())!.then((_) {
      closeAnimation();
    });
  }

  Future<void> findStatus() async {
    try {
      var response = await setupRepository.findStatus();
      if (response != null) {
        status.value = response;
      } else {
        print("aucun status");
      }
    } catch (e) {
      print("erreur finding status $e");
    }
  }

  void loadKeys() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? list = prefs.getString("shared_list");

    if (list != null) {
      keys.value = true;
    }
  }

  void loadData() async {
    await findContractActive();
    await findFolders();
    await findStatus();
    await findListWilayaNature();
    loaduser();
  }

  void initExpansion(int length) {
    expandedCards.value = List.generate(length, (_) => false);
  }

  void toggleCard(int index) {
    expandedCards[index] = !expandedCards[index];
    expandedCards.refresh();
  }

  void applyFilters(String search) {
    final query = search.trim().toLowerCase();

    folders.assignAll(
      allfolders.where((e) {
        final number = e.numDossier.trim().toLowerCase();

        if (query.isEmpty) return true;

        return number.contains(query);
      }).toList(),
    );
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Demande en cours":
        return Colors.orange; // ou Colors.amber
      case "Demande validée":
        return Colors.green;
      case "Demande en rejetée":
        return Colors.red;
      default:
        return Colors.blue; // pour "Tout" ou statut inconnu
    }
  }

  Future<void> tracking() async {
    try {
      var response = await folderRepository.tracking(numDossier!, startPoint!);
      if (response != null) {
        if (response == "204") {
          Get.back(closeOverlays: true);
          await findFolders(); // Fermer l'écran de suivi si ouvert
        } else if (response == "401") {
          await refreshtracking();
        } else {
          if (tracked.value == false) {
            tracked.value = true;
          }
          tempsRestant.value = response['temps'];
          arrivalTime.value = calculateArrivalTime(tempsRestant.value);
          distance.value = response['distance'].toDouble();
          if (distance.value > 0.01) {
            print(
              "🚚 Le dépanneur est en route... Distance restante : ${distance.value} km",
            );
          } else {
            print("✅ Le dépanneur est arrivé");

            await findFolders();
            finishedTracking();
          }
        }
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Le Tracking n\'a pas pu être effectué.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }

        print("no tracking data found");
      }
    } catch (e) {
      print("erreur tracking : $e");
    }
  }

  Future<void> findFolders() async {
    isfolderloading.value = true;
    String statut = selectedStatus.value;
    try {
      var response = await folderRepository.findFolders(statut);
      if (response != null) {
        if (response == "401") {
          await refreshfolders();
        } else {
          folders.clear();
          for (var fold in response) {
            folders.add(Folder.fromJson(fold));
          }
          allfolders.assignAll(folders);
          count.value = folders.length;
          initExpansion(folders.length);
        }
      } else {
        folders.clear();
        print("no folder found");
      }
    } catch (e) {
      print("erreur find folder : $e");
    } finally {
      isfolderloading.value = false;
    }
  }

  void showSOS() {
    Get.dialog(
      AlertDialog(
        title: Text("S.O.S"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Callbutton(number: '021980600')],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("OK", style: TextStyle(color: primaryColor)),
          ),
        ],
      ),
    );
  }

  Future<void> findOne(String numDossier) async {
    isfolderloading.value = true;

    try {
      var response = await folderRepository.findone(numDossier);
      if (response != null) {
        if (response == "404") {
          Get.back();
          await findFolders();
        } else {
          folder = Folder.fromJson(response);
          folderstatus.value = folder!.status;
        }
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("no folder found");
      }
    } catch (e) {
      print("erreur find folder : $e");
    } finally {
      isfolderloading.value = false;
    }
  }

  String formateddate(DateTime date) {
    final formattedDate = DateFormat('dd/MM/yyyy').format(date);
    return formattedDate;
  }

  Future<void> addFolder(
    String accidentLatitude,
    String accidentLongitude,
    String accidentAdresse,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    issaving.value = true;

    try {
      Map<String, dynamic> newfolder = {
        "cmpId": contract!.company.cmpId,
        "police": contract!.contratReference,

        "accidentLat": accidentLatitude,
        "accidentLong": accidentLongitude,
        "accidentAdr": accidentAdresse,
        //liste valeurs
        "remarque": remarkController.text,
        // liste valeurs return par backend
        "panneDesc": selectedpanne
            .value, // sous-liste valeur de "natureRsa = Panne" return par backend
        "files": files, //liste valeurs return par backend
      };
      print("saved folder : $newfolder");

      var response = await folderRepository.addFolder(newfolder);
      if (response != null) {
        String? list = prefs.getString("shared_list");
        if (list != null) {
          List<dynamic> sharedJson = jsonDecode(list);
          sharedlist = sharedJson.map((json) => Shared.fromJson(json)).toList();
        }
        String numDossier = response['numDossier'];

        if (numDossier.isNotEmpty) {
          Shared shared = Shared(
            numDossier: numDossier,
            latitude: accidentLatitude,
            longitude: accidentLongitude,
            panneDesc: selectedpanne.value,
          );
          sharedlist.add(shared);
          String encodedList = jsonEncode(
            sharedlist.map((s) => s.toJson()).toList(),
          );
          await prefs.setString("shared_list", encodedList);
          print(
            "dossier créé avec succès : $numDossier, latitude: $accidentLatitude, longitude: $accidentLongitude",
          );

          await findFolders();
          Get.back(closeOverlays: true);
          navigationController.changeTab(1);
          Get.snackbar(
            'Succès',
            'Dossier déclaré avec succés',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("echec de la création de dossier");
      }
    } catch (e) {
      print("erreur ajouter dossier : $e");
    } finally {
      issaving.value = false;
    }
  }

  Future<void> addimage(int fonction) async {
    final picker = ImagePicker();

    if (fonction == 0) {
      final pickedFile = await picker.pickImage(source: ImageSource.camera);

      if (pickedFile != null) {
        try {
          final bytes = await pickedFile.readAsBytes();
          base64folder = base64Encode(
            bytes,
          ); // utile seulement si tu veux l’envoyer à

          image = File(pickedFile.path);
          imagefolder.value = pickedFile.path;

          FileModel file = FileModel(
            name: "folder_image_${fold + 1}.jpeg",
            type: "image/jpeg",
            file: base64folder,
          );

          files.add(file);
          fold.value + 1;
        } catch (e) {
          print("Erreur lors de la lecture de l'image : $e");
        }
      }
    } else {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        try {
          final bytes = await pickedFile.readAsBytes();
          base64folder = base64Encode(
            bytes,
          ); // utile seulement si tu veux l’envoyer à

          image = File(pickedFile.path);
          imagefolder.value = pickedFile.path;
          FileModel file = FileModel(
            name: "folder_image_${fold + 1}.jpeg",
            type: "image/jpeg",
            file: base64folder,
          );

          files.add(file);
          fold.value + 1;
        } catch (e) {
          print("Erreur lors de la lecture de l'image : $e");
        }
      }
    }
  }

  Future<void> uploadimage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      try {
        final bytes = await pickedFile.readAsBytes();
        base64Image = base64Encode(
          bytes,
        ); // utile seulement si tu veux l’envoyer à

        image = File(pickedFile.path);
        imagePath.value = pickedFile.path;
        print("Image path: ${imagePath.value}");
        await scanDocument(image!);
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Succès',
            'Image uploadée avec succès',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }
      } catch (e) {
        print("Erreur lors de la lecture de l'image : $e");
      }
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      try {
        final bytes = await pickedFile.readAsBytes();
        base64Image = base64Encode(
          bytes,
        ); // utile seulement si tu veux l’envoyer à

        image = File(pickedFile.path);
        imagePath.value = pickedFile.path;
        print("Image path: ${imagePath.value}");
        await scanDocument(image!);
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Succès',
            'Image uploadée avec succès',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }
      } catch (e) {
        print("Erreur lors de la lecture de l'image : $e");
      }
    }
  }

  InsuranceData parse(String rawText) {
    String norm = rawText.toUpperCase();

    // 1. Extraction Police
    final policeReg = RegExp(
      r'(?:N|POLICE)[:\s°\-]*([\d\s\-]{6,22})(?=\s|[A-Z]|,|$)',
    );
    String? police = policeReg.firstMatch(norm)?.group(1)?.replaceAll(' ', '');

    // 2. Extraction Immatriculation (Robuste au bruit)
    final immReg = RegExp(
      r'(?:IMM|IMN|IMUN|INN|IML).{0,15}?(?=\d)([\d\s\.]{5,22})',
    );
    String? imm = immReg
        .firstMatch(norm)
        ?.group(1)
        ?.replaceAll(RegExp(r'[^0-9]'), '');

    // 3. Extraction Dates
    final dateReg = RegExp(r'(\d{1,2}[\s/]\d{2,3}[\s/]\d{4})');
    List<String> allDates = dateReg.allMatches(norm).map((m) {
      String d = m.group(1)!.replaceAll(' ', '/');
      // Correction OCR 111 -> 11
      return d.replaceAll(RegExp(r'/(\d)\1{2}/'), '/\$1\$1/');
    }).toList();

    allDates.sort((a, b) => _parseDate(a).compareTo(_parseDate(b)));

    // 4. Extraction Nom
    final nomReg = RegExp(
      r'M\.\s+([A-Z\s]{5,35})(?=\s(?:CITE|RUE|BT|N°|0[567]|POLICE))',
    );

    var phoneReg = RegExp(r'(0[5-7])(\s\d{2}){4}');
    String? nom = nomReg.firstMatch(norm)?.group(1)?.trim();

    String? phoneNumber = phoneReg.firstMatch(norm)?.group(0)?.trim();

    var chassisexp = RegExp(
      r'N\s*[°o0]?\s*Chass(?:is|1s)\s*[:\-]?\s*(\d+)',
      caseSensitive: false,
    );

    String? chassis = chassisexp.firstMatch(rawText)?.group(1)?.trim();

    final optionExp = RegExp(
      r'\b(Option\s*[A-Z])\s*-\s*Nomb(?:re|ro)\s+de\s+places\b',
      caseSensitive: false,
    );

    String? option = optionExp.firstMatch(rawText)?.group(1)?.trim();

    return InsuranceData(
      nomAssure: nom,
      policeN: police,
      immatriculation: imm,
      dateDebut: allDates.isNotEmpty ? allDates.first : null,
      dateEcheance: allDates.length > 1 ? allDates.last : null,
      marque: _extractMarque(norm),
      usage: norm.contains('AFFAIRE') || norm.contains('ALFAIRE')
          ? 'AFFAIRE'
          : 'TOURISME',
      phoneNumber: phoneNumber,
      chassis: chassis,
      formule: option,
    );
  }

  static DateTime _parseDate(String dateStr) {
    try {
      List<String> parts = dateStr.split('/');
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    } catch (e) {
      return DateTime(1900);
    }
  }

  static String? _extractMarque(String text) {
    final marqueReg = RegExp(
      r'\b([A-Z]{3,})\b[\s\-]*(?:[A-Z0-9]*[0-9][A-Z0-9]*)[\s\-]*N\s*I[MN]',
    );
    String? m = marqueReg.firstMatch(text)?.group(1);
    const blacklist = ["POLICE", "USAGE", "ZONE", "CHASSIS"];
    return (m != null && !blacklist.contains(m)) ? m : null;
  }

  Future<void> scanDocument(File imageFile) async {
    isscanning.value = true;
    final inputImage = InputImage.fromFile(imageFile);
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

    final RecognizedText recognizedText = await textRecognizer.processImage(
      inputImage,
    );
    String fullText = recognizedText.text;
    print("fullText : $fullText");

    List<String> lines = fullText.split('\n').map((e) => e.trim()).toList();
    print("lines : $lines");

    insuranceData = parse(fullText);

    print(insuranceData?.toJson());
    if (insuranceData?.nomAssure != null) {
      fullnameController.text = insuranceData!.nomAssure!;
    }
    if (insuranceData?.policeN != null) {
      refCodeController.text = insuranceData!.policeN!;
    }
    if (insuranceData?.phoneNumber != null) {
      phoneController.text = insuranceData!.phoneNumber!;
    }
    if (insuranceData?.dateDebut != null) {
      effetDateController.text = insuranceData!.dateDebut!;
    }
    if (insuranceData?.dateEcheance != null) {
      expDateController.text = insuranceData!.dateEcheance!;
    }
    if (insuranceData?.marque != null) {
      contratmarqueController.text = insuranceData!.marque!;
    }
    if (insuranceData?.immatriculation != null) {
      contratmatriculeController.text = insuranceData!.immatriculation!;
    }
    if (insuranceData?.formule != null) {
      optionController.text = insuranceData!.formule!;
    }
    if (insuranceData?.chassis != null) {
      chassisController.text = insuranceData!.chassis!;
    }
    await textRecognizer.close();
    isscanning.value = false;
  }

  Future<void> createContrat() async {
    issaving.value = true;
    Map<String, dynamic> contratData = {
      "refCode": refCodeController.text,
      "effetDate": effetDateController.text,
      "expirationDate": expDateController.text,
      "nom": fullnameController.text,
      "mobile": phoneController.text,
      "nomVehicule": contratmarqueController.text,
      "modele": contratmarqueController.text,
      "immatriculation": contratmatriculeController.text,
      "chassis": chassisController.text,
      "formule": optionController.text,
      "files": [
        {
          "name": "contrat_image.jpeg",
          "type": "image/jpeg", //type accepted image/jpeg image/png
          "file": base64Image, // base64
        },
      ],
    };

    try {
      var response = await folderRepository.createContrat(contratData);
      if (response != null) {
        print("Contrat créé avec succès : $response");
        refcode.value = response['refCode'];
        Get.back(closeOverlays: true);
        Get.snackbar(
          'Succès',
          'Contrat créé avec succès',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Erreur',
            'Probleme de connection. Veuillez contacter le support technique.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        print("Échec de la création du contrat.");
      }
    } catch (e) {
      print("Erreur lors de la création du contrat : $e");
    } finally {
      issaving.value = false;
    }
  }

  bool validatePhoneNumber(String phone) {
    final algerianPhoneRegex = RegExp(
      r'(\+213\s?\(0\)?|\+213|\(0\)|0)?[\s.-]?\d{1,3}[\s.-]?\d{2,3}[\s.-]?\d{2,4}([\s.-]?\d{2,})?',
    );
    if (phone.isEmpty) {
      return false;
    } else if (algerianPhoneRegex.hasMatch(phone)) {
      return true;
    } else {
      return false;
    }
  }

  void finishedTracking() async {
    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        title: Text('Le dépanneur est arrivé à destination !'),
        content: Icon(Icons.check_circle, color: Colors.green, size: 60),
        actions: [
          TextButton(
            onPressed: () {
              Get.back(closeOverlays: true); // Ferme le dialogue
              // Va à l'onglet des dossiers
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Future<void> onClose() async {
    super.onClose();
    animationController.dispose();
  }
}
