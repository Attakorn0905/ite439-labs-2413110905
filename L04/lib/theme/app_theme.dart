
import 'package:material_ui/material_ui.dart';
import '../app_style.dart';

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: Colors.white,

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
    ),

    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 16,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: AppColors.border,
          width: 1.5,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),

      hintStyle: AppText.hint,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: AppButtons.primary,
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: AppButtons.outline,
    ),
  );
}
