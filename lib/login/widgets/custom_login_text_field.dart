import 'package:flutter/material.dart';
import 'package:novidus_project/themes/app_colors.dart';

class CustomLoginTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  const CustomLoginTextField({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(color: textColor),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white, width: 0.5),
        ),
        hint: Text(
          hintText,
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}
