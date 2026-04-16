import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppTypography {
  static TextTheme get textTheme => TextTheme(
    displayLarge:  GoogleFonts.ibmPlexSans(fontSize: 48, fontWeight: FontWeight.w700, height: 1.1),
    displayMedium: GoogleFonts.ibmPlexSans(fontSize: 36, fontWeight: FontWeight.w700, height: 1.2),
    headlineLarge: GoogleFonts.ibmPlexSans(fontSize: 28, fontWeight: FontWeight.w600, height: 1.3),
    headlineMedium:GoogleFonts.ibmPlexSans(fontSize: 22, fontWeight: FontWeight.w600, height: 1.3),
    titleLarge:    GoogleFonts.ibmPlexSans(fontSize: 18, fontWeight: FontWeight.w600, height: 1.4),
    titleMedium:   GoogleFonts.ibmPlexSans(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4),
    bodyLarge:     GoogleFonts.ibmPlexSans(fontSize: 16, fontWeight: FontWeight.w400, height: 1.6),
    bodyMedium:    GoogleFonts.ibmPlexSans(fontSize: 14, fontWeight: FontWeight.w400, height: 1.6),
    bodySmall:     GoogleFonts.ibmPlexSans(fontSize: 12, fontWeight: FontWeight.w400, height: 1.5),
  );
}