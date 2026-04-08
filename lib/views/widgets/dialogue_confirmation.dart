import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import 'package:blink_solution/utils/constants.dart';

class DialogueConfirmation extends StatelessWidget {
  const DialogueConfirmation({
    Key? key,
    this.title,
    this.description,
    this.pressYes,
    this.pressNo,
  }) : super(key: key);
  final String? title;
  final String? description;
  final VoidCallback? pressYes;
  final VoidCallback? pressNo;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Color(0xFF2A8068)),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(
                    Icons.info_outline_rounded,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  title ?? "",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: Center(
                child: Text(
                  description ?? "",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: primaryColor,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: pressYes,
                  child: Text(
                    "yes".tr,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.blue[300],
                    ),
                  ),
                ),
                SizedBox(width: MediaQuery.of(context).size.width * 0.05),
                GestureDetector(
                  onTap: pressNo,
                  child: Text(
                    "no".tr,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.blue[300],
                    ),
                  ),
                ),
                SizedBox(width: MediaQuery.of(context).size.width * 0.05),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
