import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color niceBlue = Color(0xFF1188EE);
  static const Color gray = Color(0xFF172222);
  static const Color gray2 = Color(0xFF445566);
  static const Color gray3 = Color(0xFF667788);
  static const Color softGray2 = Color(0xFFBBCCDD);
  static const Color softGray3 = Color(0xFFEFF4F9);
  static const Color red = Color(0xFFEE3322);
  static const Color green = Color(0xFF01B113);
  static const Color white = Color(0xFFFFFFFF);

  // Default Colors
  static const Color lightBg = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF172222);

  // Colors from the provided image for gradient
  static const Color imageLeft = Color(0xFF0E1823);
  static const Color imageRight = Color(0xFF2189EF);

  static const Gradient appGradient = LinearGradient(
    colors: [imageLeft, imageRight],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static Color get transparent => Colors.transparent;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      textTheme: GoogleFonts.nunitoTextTheme(),
      primaryColor: AppColors.niceBlue,
      scaffoldBackgroundColor: AppColors.lightBg,
      cardColor: AppColors.softGray3,
    );
  }

  static TextStyle h1Style(BuildContext context) => GoogleFonts.alice(
    fontSize: 72,
    color: Colors.white,
  );

  static TextStyle navButtonStyle(BuildContext context) => GoogleFonts.nunito(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static TextStyle footerTextStyle(BuildContext context) => GoogleFonts.nunito(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 1000;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1100 &&
      MediaQuery.of(context).size.width >= 850;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;
}
