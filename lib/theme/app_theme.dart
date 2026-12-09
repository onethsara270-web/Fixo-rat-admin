import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const bg1 = Color(0xFF0A0E1A);
  static const bg2 = Color(0xFF0F1626);
  static const accent = Color(0xFF00E5FF);
  static const accent2 = Color(0xFF7C4DFF);
  static const glassTint = Color(0x22FFFFFF);
  static const textPrimary = Color(0xFFEAF6FF);
  static const textDim = Color(0xFF7A8FA6);

  // fonts
  static TextStyle heading({
    double size = 22,
    FontWeight weight = FontWeight.w800,
    Color color = textPrimary,
    double? letterSpacing,
  }) =>
      GoogleFonts.orbitron(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing ?? 2.0,
      );

  static TextStyle body({
    double size = 13,
    FontWeight weight = FontWeight.w500,
    Color color = textDim,
    double? letterSpacing,
  }) =>
      GoogleFonts.rajdhani(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing ?? 0.5,
      );

  static TextStyle label({
    double size = 15,
    FontWeight weight = FontWeight.w700,
    Color color = textPrimary,
  }) =>
      GoogleFonts.rajdhani(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: 0.8,
      );

  static TextStyle button({
    double size = 15,
    FontWeight weight = FontWeight.w800,
    Color color = Colors.black,
  }) =>
      GoogleFonts.orbitron(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: 1.5,
      );

  static const gradientBg = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bg1, bg2, Color(0xFF1A1030)],
  );

  static const gradientAccent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, accent2],
  );

  static BoxDecoration glass({double radius = 22}) => BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: glassTint,
        border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
        boxShadow: [
          BoxShadow(
              color: accent.withOpacity(0.08),
              blurRadius: 30,
              spreadRadius: -4),
          BoxShadow(
              color: accent2.withOpacity(0.05),
              blurRadius: 40,
              spreadRadius: -8),
        ],
      );
}