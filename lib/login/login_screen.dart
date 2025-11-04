import 'package:flutter/material.dart';
import 'package:novidus_project/login/widgets/country_code_dropdown.dart';
import 'package:novidus_project/login/widgets/custom_login_button.dart';
import 'package:novidus_project/login/widgets/custom_login_text_field.dart';
import 'package:novidus_project/themes/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryColor,
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Text(
                "Enter your\nMobile Number",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 32,
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Plase Enter your Phone Number to Continue to the App",
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  CountryCodeDropdown(onChanged: (value) {}),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomLoginTextField(
                      controller: TextEditingController(),
                      hintText: "Enter your Mobile Number",
                    ),
                  ),
                ],
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [CustomLoginButton(text: "Continue", onTap: () {})],
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
