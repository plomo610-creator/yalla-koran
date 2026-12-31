import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgPrimary = Color(0xFF07110E);
  static const Color bgCard = Color(0xFF0F1E18);
  static const Color bgElevated = Color(0xFF162A22);
  static const Color borderSubtle = Color(0xFF1F3B30);

  static const Color emerald = Color(0xFF00E676);
  static const Color emeraldMuted = Color(0xFF10B981);
  static const Color gold = Color(0xFFF5C542);
  static const Color liveRed = Color(0xFFFF4D5A);

  static const Color textPrimary = Color(0xFFF4F8F6);
  static const Color textSecondary = Color(0xFF9DB5AA);
  static const Color textMuted = Color(0xFF6B8579);

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: emerald,
        secondary: gold,
        surface: bgCard,
        error: liveRed,
        onPrimary: Color(0xFF042213),
        onSecondary: Color(0xFF1D1602),
        onSurface: textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: bgPrimary,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: borderSubtle, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF0A1713),
        indicatorColor: emerald.withValues(alpha: 0.16),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: emerald, size: 24);
          }
          return const IconThemeData(color: textMuted, size: 23);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: emerald,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            );
          }
          return const TextStyle(
            color: textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: bgCard,
        selectedColor: emerald.withValues(alpha: 0.2),
        side: const BorderSide(color: borderSubtle),
        labelStyle: const TextStyle(color: textPrimary, fontSize: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      dividerTheme: const DividerThemeData(color: borderSubtle, thickness: 1),
    );
  }
}
