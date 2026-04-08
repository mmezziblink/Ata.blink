import 'dart:convert';

import 'package:blink_solution/data/apis/folder_api.dart';

class FolderRepository {
  final FolderApi _api;

  FolderRepository.empty() : _api = FolderApi();

  FolderRepository(this._api);

  Future<dynamic> findContractActive() async {
    try {
      final response = await _api.findContractActive();
      if (response != null) {
        if (response == "401") {
          return "401";
        }
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> createContrat(Map<String, dynamic> contrat) async {
    try {
      final response = await _api.createContrat(contrat);
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> findFolders(String status) async {
    try {
      final response = await _api.findFolders(status);
      if (response != null) {
        if (response == "401") {
          return "401";
        }
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> findone(String numDossier) async {
    try {
      final response = await _api.findone(numDossier);
      if (response != null) {
        if (response == "404") {
          return "404";
        }
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> addFolder(Map<String, dynamic> folder) async {
    try {
      final response = await _api.addFolder(folder);
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> tracking(String numDossier, String startPoint) async {
    try {
      final response = await _api.tracking(numDossier, startPoint);
      if (response != null) {
        if (response == "401") {
          return "401";
        }
        if (response == "204") {
          return "204";
        }
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }
}
