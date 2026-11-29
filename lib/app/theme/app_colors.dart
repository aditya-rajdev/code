import 'package:flutter/material.dart';

/// Neo-Brutalist color palette for CodeArena.
/// Based on the reference image and requirements:
/// High contrast, thick borders, solid offset shadows, vivid accents.
class AppColors {
  // Base backgrounds & surfaces
  static const Color background = Color(0xFFFAFAF5); // Warm off-white
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color border = Color(0xFF171717); // Thick black borders
  static const Color textPrimary = Color(0xFF111111);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textMuted = Color(0xFF8E8E93);

  // Brand Accents
  static const Color yellow = Color(0xFFFFD93D); // Primary CTA, highlights, home badge
  static const Color purple = Color(0xFF8B4DFF); // Coding, custom tags, rankings
  static const Color teal = Color(0xFF27D3B5); // Live indicator, success actions
  static const Color orange = Color(0xFFFF7043); // Challenges, 1v1 arena, streaks
  static const Color blue = Color(0xFF4285F4); // Info, global contests
  static const Color green = Color(0xFF35C98A); // Accepted, run button, easy badge
  static const Color red = Color(0xFFFF4757); // Danger, violations, hard badge

  // Dark IDE & Dark Mode Palette
  static const Color darkBackground = Color(0xFF121216);
  static const Color darkCard = Color(0xFF1C1D24);
  static const Color darkBorder = Color(0xFF363945);
  static const Color darkTextPrimary = Color(0xFFF2F2F7);
  static const Color darkTextSecondary = Color(0xFFA0A0AB);

  // Code Editor Background
  static const Color codeEditorBg = Color(0xFF1A1B22);
  static const Color codeEditorLineNumberBg = Color(0xFF14151B);

  // Shadows
  static const Color shadow = Color(0xFF171717);
}
