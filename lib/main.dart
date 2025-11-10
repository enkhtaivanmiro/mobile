import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Add this import
import 'screens/login_screen.dart';

void main() {
  runApp(DigitalEmJorApp());
}

class DigitalEmJorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final primaryBlue = Color(0xFF007BFF);
    final textGray = Color(0xFF555555);

    return MaterialApp(
      title: 'Дижитал Эмийн Жор',
      theme: ThemeData(
        primaryColor: primaryBlue,
        colorScheme: ColorScheme.fromSwatch().copyWith(primary: primaryBlue),
        textTheme: GoogleFonts.notoSansTextTheme(), // Use Noto Sans for UI text
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}