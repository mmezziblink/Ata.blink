import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageUtility {
  static const String _accessTokenKey = 'access_token';
  static const String _savedUserKey = 'logged';
  static const String _communesKey = 'communes';
  static const String _devisKey = 'devis';

  static final getStorage = GetStorage();

  static Future<void> saveUserInfo() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(_savedUserKey, true);
    print("user info saved");
  }

  static Future<bool?> getUserInfo() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_savedUserKey);
  }

  static Future<void> removeUserInfo() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(_savedUserKey);
  }

  static Future<void> saveAccessToken(String accessToken) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(_accessTokenKey, accessToken);
  }

  static Future<String?> getAccessToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_accessTokenKey);
  }

  static Future<void> clearAccessToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(_accessTokenKey);
  }

  static saveCommunes(dynamic communes) {
    getStorage.write(_communesKey, communes);
  }

  static dynamic getCommunes() {
    return getStorage.read(_communesKey);
  }

  static saveDevis(dynamic devis) {
    getStorage.write(_devisKey, devis);
  }

  static dynamic getDevis() {
    return getStorage.read(_devisKey);
  }

  static clearDevis() {
    return getStorage.remove(_devisKey);
  }
}
