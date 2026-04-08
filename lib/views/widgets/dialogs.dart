import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:blink_solution/utils/constants.dart';

waitingDialogue() {
  Get.dialog(
    barrierDismissible: false,
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(32)),
      ),
      backgroundColor: primaryColor,
      title: Text('pleaseWait'.tr, style: TextStyle(color: whiteColor)),
      content: SizedBox(
        height: 150.0,
        child: Center(
          child: CircularProgressIndicator(strokeWidth: 4.5, color: whiteColor),
        ),
      ),
    ),
  );
}

fieldsAreEmptyDialogue() {
  Get.dialog(
    barrierDismissible: false,
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(32)),
      ),
      backgroundColor: primaryColor,
      title: Text('fieldsAreEmpty'.tr, style: TextStyle(color: whiteColor)),
      content: SizedBox(
        height: 150.0,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('fieldsNotFilled'.tr, style: TextStyle(color: whiteColor)),
              SizedBox(height: 20),
              CircularProgressIndicator(strokeWidth: 4.5, color: whiteColor),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('close'.tr, style: TextStyle(color: whiteColor)),
        ),
      ],
    ),
  );
}

closeDialogIfNeeded() {
  bool? isDialogOpen = Get.isDialogOpen;
  if (isDialogOpen != null && isDialogOpen) {
    Get.back();
  }
}

showPrivacyPolicyDialog() {
  Get.dialog(
    AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      backgroundColor: primaryColor,
      title: Center(
        child: Text(
          'privacyPolicy'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: whiteColor,
            fontSize: MediaQuery.sizeOf(Get.context!).height * 0.025,
          ),
        ),
      ),
      content: SingleChildScrollView(
        child: Text('introduction'.tr, style: TextStyle(color: whiteColor)),
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            side: BorderSide(width: 1.0, color: primaryColor),
          ),
          onPressed: () {
            Get.close(0);
          },
          child: Center(
            child: Text(
              'close'.tr,
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

showConfirmDialog() {
  Get.dialog(
    AlertDialog(
      backgroundColor: primaryColor,
      title: Center(
        child: Text(
          'confirmExit'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: whiteColor,
            fontSize: MediaQuery.sizeOf(Get.context!).height * 0.02,
          ),
        ),
      ),
      content: SingleChildScrollView(
        child: Text('exitApp'.tr, style: TextStyle(color: whiteColor)),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: successfulColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                side: BorderSide(width: 1.0, color: whiteColor),
              ),
              onPressed: () {
                Get.close(0);
              },
              child: SizedBox(
                width: MediaQuery.sizeOf(Get.context!).width * 0.18,
                child: Center(
                  child: Text(
                    'cancel'.tr,
                    style: TextStyle(
                      color: whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: warningColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                side: BorderSide(width: 1.0, color: whiteColor),
              ),
              onPressed: () {
                SystemNavigator.pop();
              },
              child: SizedBox(
                width: MediaQuery.sizeOf(Get.context!).width * 0.18,
                child: Center(
                  child: Text(
                    'close'.tr,
                    style: TextStyle(
                      color: whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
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
