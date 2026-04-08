import 'package:blink_solution/data/apis/otp_api.dart';

class OtpRepository {
  final OtpApi _api;
  OtpRepository.empty() : _api = OtpApi();
  OtpRepository(this._api);

  Future<dynamic> checkOtp(String secretKey) async {
    try {
      var result = await _api.checkOtp(secretKey);
      return result;
    } catch (e) {
      throw Exception('An error check otp occurred: $e');
    }
  }

  Future<dynamic> resendOtp() async {
    try {
      var result = await _api.resendOtp();
      return result;
    } catch (e) {
      throw Exception('An error resend otp occurred: $e');
    }
  }

  Future<dynamic> checkRessetPasswordOtp(String secretKey, String uuid) async {
    try {
      var result = await _api.checkResetPasswordOtp(secretKey, uuid);
      return result;
    } catch (e) {
      throw Exception('An error check reset passaword otp occurred: $e');
    }
  }
}
