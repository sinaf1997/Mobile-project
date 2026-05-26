import 'package:flutter/material.dart';
import '../models/complaint.dart';

class AppTheme {
  static const Color primary = Color(0xFF1A56DB);
  static const Color primaryDark = Color(0xFF1141A3);
  static const Color secondary = Color(0xFF7E3AF2);
  static const Color success = Color(0xFF0E9F6E);
  static const Color warning = Color(0xFFFF8A4C);
  static const Color danger = Color(0xFFF05252);
  static const Color surface = Color(0xFFF9FAFB);
  static const Color cardBg = Colors.white;
  static const Color textPrimary = Color(0xFF111928);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: surface,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: border, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        labelStyle: const TextStyle(color: textSecondary),
      ),
    );
  }

  static Color statusColor(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.pending:
        return warning;
      case ComplaintStatus.inProgress:
        return primary;
      case ComplaintStatus.resolved:
        return success;
      case ComplaintStatus.rejected:
        return danger;
    }
  }

  static Color statusBg(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.pending:
        return const Color(0xFFFFF3E0);
      case ComplaintStatus.inProgress:
        return const Color(0xFFEBF5FF);
      case ComplaintStatus.resolved:
        return const Color(0xFFDEF7EC);
      case ComplaintStatus.rejected:
        return const Color(0xFFFDE8E8);
    }
  }

  static IconData categoryIcon(ComplaintCategory category) {
    switch (category) {
      case ComplaintCategory.infrastructure:
        return Icons.construction_rounded;
      case ComplaintCategory.academic:
        return Icons.school_rounded;
      case ComplaintCategory.administrative:
        return Icons.admin_panel_settings_rounded;
      case ComplaintCategory.safety:
        return Icons.shield_rounded;
      case ComplaintCategory.hygiene:
        return Icons.clean_hands_rounded;
      case ComplaintCategory.other:
        return Icons.more_horiz_rounded;
    }
  }

  static Color categoryColor(ComplaintCategory category) {
    switch (category) {
      case ComplaintCategory.infrastructure:
        return const Color(0xFF6366F1);
      case ComplaintCategory.academic:
        return const Color(0xFF0E9F6E);
      case ComplaintCategory.administrative:
        return const Color(0xFF1A56DB);
      case ComplaintCategory.safety:
        return const Color(0xFFE02424);
      case ComplaintCategory.hygiene:
        return const Color(0xFF0694A2);
      case ComplaintCategory.other:
        return const Color(0xFF9CA3AF);
    }
  }
}
