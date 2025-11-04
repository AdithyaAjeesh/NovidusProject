import 'package:flutter/material.dart';
import 'package:novidus_project/home/home_screen.dart';
import 'package:novidus_project/login/service/authentication_service.dart';
import 'package:novidus_project/themes/app_colors.dart';

class LoginController extends ChangeNotifier {
  AuthenticationService authenticationService = AuthenticationService();

  String countryCode = "+91";

  TextEditingController phoneNumberController = TextEditingController();
  bool isLogginIn = false;

  void setCountryCode({required String value}) {
    countryCode = value;
    notifyListeners();
  }

  Future<void> verifyOtp({required BuildContext context}) async {
    final phoneNumber = phoneNumberController.text.trim();
    if (countryCode.isNotEmpty && phoneNumber.isNotEmpty) {
      isLogginIn = true;
      notifyListeners();

      bool success = await authenticationService.verifyOtp(
        countryCode: countryCode,
        phoneNumber: phoneNumber,
      );
      if (success) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
        isLogginIn = false;
        notifyListeners();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Failed to Login",
              style: TextStyle(color: textColor),
            ),
          ),
        );
        isLogginIn = false;
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: primaryColor,
          content: Text(
            "Please Select the Country Code and Enter your Mobile Number",
            style: TextStyle(color: textColor),
          ),
        ),
      );
    }
  }
}
