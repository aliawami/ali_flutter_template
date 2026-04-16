import 'package:flutter/material.dart';
abstract class AppColors {

  // ---- Dark mode: navy + gold ----
  static const darkModePrimary = Color(0xFF102A43); // navy
  static const darkModeSecondary = Color(0xFFF2C14E); // gold
  static const darkModeBackground = Color(0xFF0B172A); // deep navy background
  static const darkModeText = Color(0xFFF8FAFC); // high contrast text
  static const darkModeTextSecondary = Color(0xFFD9E2EC);
  static const darkModeTextTertiary = Color(0xFFBCCCDC);
  static const darkModeTextQuaternary = Color(0xFF9FB3C8);
  static const darkModeTextQuinary = Color(0xFFE8B949); // muted gold accent text
  static const darkModeTextSenary = Color(0xFF627D98);

  // ---- Light mode: soft navy + warm gold ----
  static const lightModePrimary = Color(0xFF1F3A5F); // softer navy
  static const lightModeSecondary = Color(0xFFC99A2E); // warm gold
  static const lightModeBackground = Color(0xFFF8FAFC); // off-white with blue tint
  static const lightModeText = Color(0xFF102A43); // primary readable text
  static const lightModeTextSecondary = Color(0xFF243B53);
  static const lightModeTextTertiary = Color(0xFF486581);
  static const lightModeTextQuaternary = Color(0xFF627D98);
  static const lightModeTextQuinary = Color(0xFF9FB3C8);
  static const lightModeTextSenary = Color(0xFFBCCCDC);
}
