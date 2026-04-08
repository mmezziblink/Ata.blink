import 'dart:async';

import 'package:animate_do/animate_do.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:bridge_assist/controllers/splash_screen_controller.dart';
import 'package:bridge_assist/views/screens/home_screen.dart';
import 'package:bridge_assist/views/screens/login/login_screen.dart';

import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  static String routeName = "/splash";
  const SplashScreen({Key? key}) : super(key: key);
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashScreenController splashScreenController = Get.put(
    SplashScreenController(),
  );
  final int TIME_OUT = 1500;

  bool? isFingerPrintActivated;

  onInitPage() async {
    await splashScreenController.checklogin();
  }

  @override
  void initState() {
    super.initState();
    onInitPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Container(decoration: const BoxDecoration(color: Colors.white)),
          Stack(
            children: <Widget>[
              FadeIn(
                duration: const Duration(milliseconds: 2000),
                child: Center(
                  child: Center(
                    child: Image.asset(
                      "assets/images/logobrige.png",
                      height: 80,
                    ),
                  ),
                ),
              ),
              const Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    "Powered by B-LINK",
                    softWrap: true,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,
                      color: Colors.black54,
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

  @override
  dispose() {
    super.dispose();
  }
}
