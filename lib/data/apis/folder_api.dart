import 'dart:convert';

import 'package:blink_solution/utils/storage_utility.dart';
import 'package:blink_solution/utils/urls.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/encryption.dart';

class FolderApi {
  Future<String?> findContractActive() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/contrat/find-contract-active'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else if (response.statusCode == 401) {
        return "401";
      } else {
        print("response status code : ${response.statusCode}");
        print("response body : ${response.body}");
        return null;
      }
    } catch (error) {
      print('Error during find contract: $error');
      throw Exception('Failed to find contract');
    }
  }

  Future<String?> createContrat(Map<String, dynamic> contrat) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/contrat/create-contrat'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode(contrat),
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
      print('Error during create contract: $error');
      throw Exception('Failed to create contract');
    }
  }

  Future<String?> findFolders(String status) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/folder/find-folders-status'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode({"status": status}),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else if (response.statusCode == 401) {
        return "401";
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

  Future<String?> findone(String numDossier) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/folder/find-folder'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode({"numDossier": numDossier}),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else if (response.statusCode == 404) {
        return "404";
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

  Future<String?> addFolder(Map<String, dynamic> folder) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/folder/create-folder'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode(folder),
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

  Future<String?> tracking(String numDossier, String startPoint) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final response = await http
          .post(
            Uri.parse('${AppUrls.baseUrl}/calcul/calculate-distance-temps'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${prefs.getString("token")}',
            },
            body: jsonEncode({
              "numDossier": numDossier,
              "startPoint": startPoint,
            }),
          )
          .timeout(Duration(seconds: 45));

      if (response.statusCode == 200) {
        return response.body;
      } else if (response.statusCode == 401) {
        return "401";
      } else if (response.statusCode == 204) {
        print("No content for tracking update");
        return "204";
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
