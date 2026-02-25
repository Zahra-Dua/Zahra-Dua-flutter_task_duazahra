import 'package:flutter/material.dart';

class AppColors {
  // Primary gradient colors
  static const Color gradientStart = Color(0xFF329CFB); // Blue
  static const Color gradientEnd = Color(0xFF15D59D); // Green

  static const Color teal = Color(0xFF15D59D);
  static const Color blue = Color(0xFF329CFB);
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color bgLight = Color(0xFFF5F5F5);
  static const Color cardBg = Colors.white;
  static const Color divider = Color(0xFFE8E8E8);
  static const Color searchBg = Color(0xFFF2F2F7);

  // The app gradient used in header + selected borders
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Vertical variant for header
  static const LinearGradient headerGradient = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
