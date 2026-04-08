import 'package:blink_solution/utils/Constants.dart';
import 'package:flutter/material.dart';

class CopyrightBar extends StatelessWidget {
  const CopyrightBar({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: EdgeInsets.all(16),
      color: whiteColor,
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Powered by BLINK Solution",
            style: TextStyle(color: Colors.grey),
          ),
          Text("Bridge Assist", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
