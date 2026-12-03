import 'package:material_ui/material_ui.dart';

class BmwTheme {
  static const Color background = Color(0xFF0A0C10);
  static const Color surface = Color(0xFF12161F);
  static const Color surfaceElevated = Color(0xFF1A202C);
  static const Color border = Color(0xFF262E3D);
  static const Color bmwBlue = Color(0xFF1C69D4);
  static const Color mLightBlue = Color(0xFF0099DC);
  static const Color mDarkBlue = Color(0xFF003B78);
  static const Color mRed = Color(0xFFE62B25);
  static const Color textPrimary = Color(0xFFF5F7FA);
  static const Color textSecondary = Color(0xFF9AA4B2);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: bmwBlue,
        secondary: mRed,
        surface: surface,
      ),
      cardTheme: CardThemeData(
        color: surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border),
        ),
        elevation: 0,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
      ),
      useMaterial3: true,
    );
  }
}

String formatUsd(int amount) {
  final str = amount.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    final reverseIdx = str.length - i;
    if (i > 0 && reverseIdx % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(str[i]);
  }
  return '\$$buffer';
}
