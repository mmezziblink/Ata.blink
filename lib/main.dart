import 'dart:async';
import 'dart:isolate';
import 'dart:io';
import 'dart:ui';

import 'package:blink_solution/utils/my_http_overrides.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/utils/languages.dart';

import 'package:blink_solution/views/screens/splash_screen.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:in_app_update/in_app_update.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

final StreamController<String?> selectNotificationStream =
    StreamController<String?>.broadcast();
String? selectedNotificationPayload;
const String darwinNotificationCategoryText = 'textCategory';
const String darwinNotificationCategoryPlain = 'plainCategory';

@pragma('vm:entry-point')
Future<void> requestPermissions() async {
  // Request notification permission
  final notificationStatus = await Permission.notification.request();

  if (notificationStatus == PermissionStatus.granted) {
    print("Notification permission granted");
  } else if (notificationStatus == PermissionStatus.denied) {
    print("Notification permission denied");
    await Permission.notification.request();
  } else if (notificationStatus == PermissionStatus.permanentlyDenied) {
    print("Notification permission permanently denied");
    await Permission.notification.request();
  }

  final locationStatus = await Permission.location.request();
  if (locationStatus == PermissionStatus.granted) {
    print("Location permission granted");
  } else if (locationStatus == PermissionStatus.denied) {
    print("Location permission denied");
    await Permission.location.request();
  } else if (locationStatus == PermissionStatus.permanentlyDenied) {
    print("Location permission permanently denied");
    await Permission.location.request();
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await requestPermissions();

  // Firebase.initializeApp();
  // FirebaseMessaging.instance.setAutoInitEnabled(false);

  // FlutterDownloader.registerCallback(downloadCallback);
  checkForUpdate();
  await Hive.initFlutter();

  var prefs = await SharedPreferences.getInstance();
  final String? langCode = prefs.getString("lang");

  // Si pas de langue sauvegardée → "fr"
  final Locale initialLocale = Locale(
    langCode ?? "fr",
    langCode?.toUpperCase() ?? "FR",
  );

  runApp(MyApp(initialLocale: initialLocale));
}

Future<void> checkForUpdate() async {
  try {
    var updateInfo = await InAppUpdate.checkForUpdate();

    if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
      // Une mise à jour est disponible
      _showUpdateDialog();
    }
  } catch (e) {
    print("Erreur lors de la vérification de la mise à jour: $e");
  }
}

void _showUpdateDialog() {
  Get.dialog(
    AlertDialog(
      title: Text("Mise à jour disponible"),
      content: Text("Une nouvelle version est disponible sur le Play Store."),
      actions: [
        TextButton(
          onPressed: () {
            InAppUpdate.performImmediateUpdate().catchError((e) {
              print("Erreur lors de la mise à jour: $e");
            });
          },
          child: Text("Mettre à jour"),
        ),
      ],
    ),
  );
}

class MyApp extends StatelessWidget {
  final Locale initialLocale;
  const MyApp({Key? key, required this.initialLocale}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    return GetMaterialApp(
      locale: initialLocale,
      fallbackLocale: const Locale('fr', 'FR'),
      translations: Languages(),
      supportedLocales: const [Locale('fr', 'FR'), Locale('ar', 'AR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: Color(0xFFFFFFFF),
      ),
      home: SplashScreen(),
    );
  }
}
