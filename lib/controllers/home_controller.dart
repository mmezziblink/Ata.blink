import 'dart:typed_data';

import 'package:blink_solution/data/repositories/setup_repository.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  SetupRepository setupRepository = SetupRepository.empty();
  Rxn<Uint8List> logoBytes = Rxn<Uint8List>();
  RxBool islogocharging = false.obs;
  @override
  Future<void> onInit() async {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      findCompanyLogo();
    });
  }

  Uint8List extractPng(Uint8List bytes) {
    // Signature PNG
    final pngHeader = [137, 80, 78, 71, 13, 10, 26, 10];

    // Chercher où commence le PNG
    int offset = -1;
    for (int i = 0; i < bytes.length - pngHeader.length; i++) {
      bool found = true;
      for (int j = 0; j < pngHeader.length; j++) {
        if (bytes[i + j] != pngHeader[j]) {
          found = false;
          break;
        }
      }
      if (found) {
        offset = i;
        break;
      }
    }

    if (offset == -1) {
      throw Exception('PNG header not found');
    }

    // Retourner uniquement les bytes à partir du header
    return bytes.sublist(offset);
  }

  Future<void> findCompanyLogo() async {
    islogocharging.value = true;
    try {
      var response = await setupRepository.companyLogo();
      if (response != null) {
        logoBytes.value = extractPng(response);
      } else {
        print("no company logo found");
      }
    } catch (e) {
      print("erreur find company logo : $e");
    } finally {
      islogocharging.value = false;
    }
  }

  @override
  Future<void> onClose() async {
    super.onClose();
  }
}
