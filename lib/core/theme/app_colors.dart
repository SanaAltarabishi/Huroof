import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand ────────────────────────────────────────
  static const Color primary = Color(0xFF4A90D9);
  static const Color primaryLight = Color(0xFFD6E8F7);
  static const Color secondary = Color(0xFF4CAF50);
  static const Color secondaryLight = Color(0xFFD4EFDC);
  static const Color accent = Color(0xFFE07B39);
  static const Color accentLight = Color(0xFFFCE8D8);

  // ── Background ───────────────────────────────────
  // أوف وايت دافئ — مهم لعسر القراءة (مو أبيض ناصع)
  static const Color background = Color(0xFFFFF8F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);

  // ── Text ─────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1C1C1C);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textHint = Color(0xFF9E9E9E);

  // ── Game Colors ───────────────────────────────────
  static const Color letterBlue = Color(0xFF4A90D9);
  static const Color letterOrange = Color(0xFFE07B39);
  static const Color letterGreen = Color(0xFF4CAF50);
  static const Color letterPurple = Color(0xFF9C27B0);
  static const Color letterRed = Color(0xFFE53935);
  static const Color letterYellow = Color(0xFFFFB300);

  // ── Feedback ──────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFB300);
  static const Color info = Color(0xFF4A90D9);

  // ── Rewards ───────────────────────────────────────
  static const Color gold = Color(0xFFFFD700);
  static const Color silver = Color(0xFFC0C0C0);
  static const Color bronze = Color(0xFFCD7F32);

  // Game letter colors list
  static const List<Color> gameColors = [
    letterBlue,
    letterOrange,
    letterGreen,
    letterPurple,
    letterYellow,
  ];
}
