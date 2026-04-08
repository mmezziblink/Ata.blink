import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/utils/Constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Callbutton extends StatelessWidget {
  String number;
  Callbutton({super.key, required this.number});
  FolderController folderController = Get.find<FolderController>();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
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
