import 'dart:convert';

import 'package:blink_solution/data/apis/folder_api.dart';
import 'package:blink_solution/data/apis/setup_api.dart';

class SetupRepository {
  final SetupApi _api;

  SetupRepository.empty() : _api = SetupApi();

  SetupRepository(this._api);

  Future<dynamic> companyLogo() async {
    try {
      final response = await _api.companyLogo();
      if (response != null) {
        return response;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> findStatus() async {
    try {
      final response = await _api.findStatus();
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> findListItemPanne(
    String formule,
    String effectdate,
    String nature,
  ) async {
    try {
      final response = await _api.findListItemPanne(
        formule,
        effectdate,
        nature,
      );
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }

  Future<dynamic> findListWilayaNature() async {
    try {
      final response = await _api.findListWilayaNature();
      if (response != null) {
        var responseData = jsonDecode(response)["data"];
        return responseData;
      }
    } catch (e) {
      print("my exception : $e");
    }
  }
}
