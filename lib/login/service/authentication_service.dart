import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

class AuthenticationService {
  Future<bool> verifyOtp({
    required String countryCode,
    required String phoneNumber,
  }) async {
    try {
      final url = Uri.parse("https://frijo.noviindus.in/api/otp_verified");
      final body = jsonEncode({
        "country_code": countryCode,
        "phone": phoneNumber,
      });
      final response = await http.post(
        url,
        body: body,
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200 || response.statusCode == 202) {
        log("Verifyed Otp Successfully");
        return true;
      } else {
        log("Verifyed Otp Faild : ${response.statusCode}");
        return false;
      }
    } catch (e, s) {
      log("Failed To Verify Otp : $e , Stack : $s");
      return false;
    }
  }
}
