import 'dart:convert';
import 'dart:typed_data';

import 'package:blink_solution/models/user.dart';
import 'package:blink_solution/utils/app_functions.dart';
import 'package:blink_solution/views/screens/login/login_screen.dart';
import 'package:blink_solution/views/widgets/dialogue_confirmation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  RxString username = "".obs;

  Uint8List imageBytes = Uint8List(0);
  String base64Image = '';

  RxString imagePath = ''.obs;
  RxBool isuploading = false.obs;
  @override
  void onInit() {
    super.onInit();
    user();

    // Your controller logic here
  }

  Future<void> user() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    User? user = await AppFunction.getUserFromAccessToken();
    String? storedUsername = user!.username;

    username.value = storedUsername;

    String? profile = prefs.getString("profil");
    if (profile != null) {
      base64Image = profile;
      imageBytes = base64Decode(base64Image);
      imagePath.value = base64Image;
    }
  }

  @override
  void onClose() {
    super.onClose();
    // Clean up resources if needed
  }

  Future<void> uploadimage() async {
    isuploading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        imageBytes = bytes;
        base64Image = base64Encode(
          bytes,
        ); // utile seulement si tu veux l’envoyer à

        imagePath.value = pickedFile.path;
        await prefs.setString("profil", base64Image);
        print("Image path: ${imagePath.value}");
      }
    } catch (e) {
      print("Erreur lors de la lecture de l'image : $e");
    } finally {
      isuploading.value = false;
    }
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    Get.dialog(
      DialogueConfirmation(
        title: "confirmation".tr,
        description: "are_you_sure_logout".tr,
        pressNo: () {
          Get.back();
        },
        pressYes: () async {
          await prefs.remove("token");
          await prefs.remove("username");
          await prefs.remove("isLoged");

          Get.offAll(() => LoginScreen());
        },
      ),
    );
  }
}
