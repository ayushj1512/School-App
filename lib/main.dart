import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:school_app/components/splashScreen.dart';
import 'context/themeContext.dart'; // Your custom theme file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Manager App',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme.copyWith(
        textTheme: GoogleFonts.manropeTextTheme(),
      ),
      home: SplashScreen(),
    );
  }
}
