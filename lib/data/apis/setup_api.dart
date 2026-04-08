import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:blink_solution/utils/storage_utility.dart';
import 'package:blink_solution/utils/urls.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/encryption.dart';

class SetupApi {
  Future<dynamic> companyLogo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/setup/logo-company'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during find logo: $error');
      throw Exception('Failed to find logo');
    }
  }

  Future<dynamic> findStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .get(
            Uri.parse('${AppUrls.baseUrl}/setup/find-status'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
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
      print('Error during find status: $error');
      throw Exception('Failed to find status');
    }
  }

  Future<String?> findListItemPanne(
    String formule,
    String effectdate,
    String nature,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/setup/list-item-panne'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode({
              "formule": formule,
              "dateEffet": effectdate,
              "nature": nature,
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
      print('Error during find folder: $error');
      throw Exception('Failed to find folder');
    }
  }

  Future<String?> findListWilayaNature() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .get(
            Uri.parse('${AppUrls.baseUrl}/setup/list-wilaya-nature'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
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
      print('Error during find folder: $error');
      throw Exception('Failed to find folder');
    }
  }
}
