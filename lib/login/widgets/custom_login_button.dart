import 'package:flutter/material.dart';

class CustomLoginButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool showLoading;

  const CustomLoginButton({
    super.key,
    required this.onTap,
    required this.text,
    required this.showLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF171717),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white, width: 0.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Text(text, style: TextStyle(color: Colors.white)),
                  SizedBox(width: 15),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color(0xFFC70000),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: showLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Icon(Icons.arrow_right, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
