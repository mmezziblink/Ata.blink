import 'dart:convert';

import 'package:blink_solution/utils/encryption.dart';
import 'package:blink_solution/utils/urls.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class OtpApi {
  Future<String?> checkOtp(String secretKey) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");
    try {
      final response = await http.post(
        Uri.parse('${AppUrls.baseUrl}/user/check-otp'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"secretKey": Encryption.encryptText(secretKey)}),
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print('Failed to check otp ${response.statusCode} -- ${response.body}');
        return null;
      }
    } catch (e) {
      print("Failed to connect to the server 1 $e");
      throw Exception('Failed to connect to the server 1 ${e} --');
    }
  }

  Future<String?> resendOtp() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");
    try {
      final response = await http.post(
        Uri.parse('${AppUrls.baseUrl}/user/resend-otp'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print(
          'Failed to resend otp ${response.statusCode} -- ${response.body}',
        );
        return null;
      }
    } catch (e) {
      print("Failed to connect to the server 1 $e");
      throw Exception('Failed to connect to the server 1 ${e} --');
    }
  }

  Future<String?> checkResetPasswordOtp(String secretKey, String uuid) async {
    try {
      final response = await http.post(
        Uri.parse('${AppUrls.baseUrl}/user/check-otp-reset-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "secretKey": Encryption.encryptText(secretKey),
          "uuid": Encryption.encryptText(uuid),
        }),
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print(
          'Failed to check reset ${response.statusCode} -- ${response.body}',
        );
        return null;
      }
    } catch (e) {
      print("Failed to check reset to the server 1 $e");
      throw Exception('Failed to connect to the server 1 ${e} --');
    }
  }
}
