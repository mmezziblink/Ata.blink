import 'dart:convert';

import 'package:blink_solution/models/user.dart';
import 'package:blink_solution/utils/storage_utility.dart';
import 'package:blink_solution/utils/urls.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/encryption.dart';

class AuthenticationApi {
  Future<String?> login(String username, String password) async {
    print("password before encryption: $password");
    print("password after encryption: ${Encryption.encryptText(password)}");
    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/user/sign-in'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'username': username,
              'password': Encryption.encryptText(password),
            }),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during login: $error');
      throw Exception('Failed to login');
    }
  }

  Future<String?> register(
    String company,
    String usrRefCode,
    String mobile,
    String username,
    String firstname,
    String lastname,
    String password,
    String confirmpasword,
  ) async {
    print("password before encryption: $password");
    print("password after encryption: ${Encryption.encryptText(password)}");

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/user/sign-up'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'company': company,
              'usrRegistration': usrRefCode,
              'username': username,
              'password': Encryption.encryptText(password),
              'confirmPassword': Encryption.encryptText(confirmpasword),
              'usrFirstName': lastname,
              'usrLastName': firstname,
              'usrMobile': mobile,
            }),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else if (response.statusCode == 400) {
        return "400";
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during login: $error');
      throw Exception('Failed to login');
    }
  }

  Future<String?> resetPasswordOtp(String uuid) async {
    try {
      final response = await http.post(
        Uri.parse('${AppUrls.baseUrl}/user/reset-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"uuid": Encryption.encryptText(uuid)}),
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print(
          'Failed to reset password ${response.statusCode} -- ${response.body}',
        );
        return null;
      }
    } catch (e) {
      print("Failed to connect to the server 1 $e");
      throw Exception('Failed to connect to the server 1 ${e} --');
    }
  }

  Future<String?> changePassword(String newPassword) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? resetToken = prefs.getString("resetToken");
    try {
      final response = await http.post(
        Uri.parse('${AppUrls.baseUrl}/user/change-password'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $resetToken',
        },
        body: jsonEncode({"newPassword": Encryption.encryptText(newPassword)}),
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print(
          'Failed to reset password ${response.statusCode} -- ${response.body}',
        );
        return null;
      }
    } catch (e) {
      print("Failed to connect to the server 1 $e");
      throw Exception('Failed to connect to the server 1 ${e} --');
    }
  }

  Future<String?> refreshToken(User? user) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      String? userToken = prefs.getString("token");
      if (user != null && userToken != null) {
        final response = await http.post(
          Uri.parse('${AppUrls.baseUrl}/user/refresh-token'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'userCode': user.email,
            'accessToken': Encryption.encryptText(userToken),
          }),
        );
        if (response.statusCode == 200) {
          return response.body;
        } else {
          return null;
        }
      } else {
        return null;
      }
    } catch (error) {
      print('Error during Refresh token : $error');
      throw Exception('Failed to Refresh token');
    }
  }

  Future<String?> findUser(String usercode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/user/find-user'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode({"usrcode": usercode}),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during login: $error');
      throw Exception('Failed to find user');
    }
  }

  Future<String?> findCompanies() async {
    try {
      print("secret key : ${Encryption.encryptText("\$2^F!3#A7b@9C")}");
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/setup/list-companies'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              "secretKey": Encryption.encryptText("\$2^F!3#A7b@9C"),
            }),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during companies: $error');
      throw Exception('Failed to find companies');
    }
  }

  Future<String?> findSum(String asrcode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/opportunity/total'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode({"asrcode": asrcode}),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during login: $error');
      throw Exception('Failed to login');
    }
  }

  Future<String?> stats() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      final response = await http.post(
        Uri.parse('${AppUrls.baseUrl}/user/stats'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${prefs.getString("token")}',
        },
      );
      if (response.statusCode == 200) {
        return response.body;
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during finding prospects : $error');
      throw Exception('Failed to finding prospects');
    }
  }
}
