import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette based on the generated design system
  static const Color primary = Color(0xFF2563EB); // Tracking blue
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF1E40AF);

  // Accent & CTA
  static const Color cta = Color(0xFFF97316); // Delivery orange

  // Background and surfaces
  static const Color background = Color.fromARGB(255, 248, 248, 248); // Or maybe #F9F9F9 for cards depending
  static const Color surface = Colors.white;
  static const Color card = Colors.white;

  // Text colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textHint = Color(0xFF94A3B8);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Custom elements
  static const Color bottomNavBackground = Color(
    0xFF1E1E1E,
  ); // Very dark gray/black
  static const Color searchBackground = Color(0xFFF1F5F9);
}
