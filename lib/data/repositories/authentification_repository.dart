import 'dart:convert';

import 'package:blink_solution/data/apis/authentication_api.dart';
import 'package:blink_solution/models/user.dart';

class AuthenticationRepository {
  final AuthenticationApi _api;

  AuthenticationRepository.empty() : _api = AuthenticationApi();

  AuthenticationRepository(this._api);

  login(String username, String password) async {
    try {
      final response = await _api.login(username, password);
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      } else {
        return "";
      }
    } catch (e) {
      print("my exception : $e");
      return "";
    }
  }

  register(
    String company,
    String usrRefCode,
    String mobile,
    String username,
    String firstname,
    String lastname,
    String password,
    String confirmpasword,
  ) async {
    try {
      final response = await _api.register(
        company,
        usrRefCode,
        mobile,
        username,
        firstname,
        lastname,
        password,
        confirmpasword,
      );
      if (response != null) {
        if (response == "400") {
          return "400";
        }
        var responseData = jsonDecode(response)["data"];

        return responseData;
      } else {
        return null;
      }
    } catch (e) {
      print("my exception : $e");
      throw Exception('Failed to Refresh token');
    }
  }

  Future<String?> refreshToken(User? user) async {
    try {
      final response = await _api.refreshToken(user);
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        var accessToken = responseData['refreshToken'];
        return accessToken;
      } else {
        return null;
      }
    } catch (e) {
      print("my exception : $e");
      throw Exception('Failed to Refresh token');
    }
  }

  Future<dynamic> ressetPasswordOtp(String uuid) async {
    try {
      var result = await _api.resetPasswordOtp(uuid);
      return result;
    } catch (e) {
      throw Exception('An error reset password  occurred: $e');
    }
  }

  Future<dynamic> findUser(String userCode) async {
    try {
      final response = await _api.findUser(userCode);
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      } else {
        return "";
      }
    } catch (e) {
      print("my exception : $e");
      return "";
    }
  }

  Future<dynamic> findCompanies() async {
    try {
      final response = await _api.findCompanies();
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      } else {
        return "";
      }
    } catch (e) {
      print("my exception companies : $e");
      return "";
    }
  }

  Future<dynamic> findSum(String asrcode) async {
    try {
      final response = await _api.findSum(asrcode);
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      } else {
        return "";
      }
    } catch (e) {
      print("my exception : $e");
      return "";
    }
  }

  Future<dynamic> stats() async {
    try {
      final response = await _api.stats();
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      } else {
        return "";
      }
    } catch (e) {
      print("my exception : $e");
      return "";
    }
  }

  Future<dynamic> changePassword(String newPassword) async {
    try {
      var response = await _api.changePassword(newPassword);
      if (response != null) {
        var responseData = jsonDecode(response);
        return responseData;
      }
    } catch (e) {
      throw Exception('An error check reset passaword otp occurred: $e');
    }
  }
}
