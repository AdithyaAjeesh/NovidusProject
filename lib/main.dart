import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:novidus_project/login/controller/login_controller.dart';
import 'package:novidus_project/login/login_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginController()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          fontFamily: 'Montserrat',
          textTheme: GoogleFonts.montserratTextTheme(),
        ),
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
