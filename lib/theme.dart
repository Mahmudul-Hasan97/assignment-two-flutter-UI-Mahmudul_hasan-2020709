import 'package:flutter/material.dart';

/// App-wide dark mode switch. The Profile page toggles it and
/// [StudyApp] listens to it, so the whole app rebuilds with new colors.
final ValueNotifier<bool> darkModeNotifier = ValueNotifier<bool>(false);

/// Colors picked to match the Figma design.
/// Each color returns the light or dark version depending on [darkModeNotifier].
class AppColors {
  static bool get _dark => darkModeNotifier.value;

  static Color get primary => const Color(0xFF1E5EFF);
  static Color get primaryDark => const Color(0xFF1746C7);
  static Color get primaryLight =>
      _dark ? const Color(0xFF1E2A4A) : const Color(0xFFE6EEFF);

  static Color get background =>
      _dark ? const Color(0xFF0F1117) : const Color(0xFFF6F7FB);
  static Color get card => _dark ? const Color(0xFF1A1D26) : Colors.white;
  static Color get border =>
      _dark ? const Color(0xFF2A2E3A) : const Color(0xFFE8EAF0);

  static Color get textDark =>
      _dark ? const Color(0xFFE8EAF0) : const Color(0xFF111827);
  static Color get textGrey =>
      _dark ? const Color(0xFF9AA3B8) : const Color(0xFF8A92A6);

  static Color get red => const Color(0xFFE5484D);
  static Color get redLight =>
      _dark ? const Color(0xFF3A1F22) : const Color(0xFFFDECEC);
  static Color get orange => const Color(0xFFF59E0B);
  static Color get orangeLight =>
      _dark ? const Color(0xFF3A2E15) : const Color(0xFFFEF3DC);
  static Color get green => const Color(0xFF22A861);
  static Color get greenLight =>
      _dark ? const Color(0xFF16322A) : const Color(0xFFE4F6EC);
}

ThemeData buildAppTheme({bool dark = false}) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1E5EFF),
      brightness: dark ? Brightness.dark : Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'Roboto',
  );
}
