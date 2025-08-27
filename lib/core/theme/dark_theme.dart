import 'package:flutter/material.dart';
import 'package:display/core/constants/app_colors.dart';
import 'package:display/core/constants/app_dimensions.dart';

class DarkTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: _buildColorScheme(),
      textTheme: _buildTextTheme(),
      appBarTheme: _buildAppBarTheme(),
      elevatedButtonTheme: _buildElevatedButtonTheme(),
      outlinedButtonTheme: _buildOutlinedButtonTheme(),
      textButtonTheme: _buildTextButtonTheme(),
      inputDecorationTheme: _buildInputDecorationTheme(),
      cardTheme: _buildCardTheme(),
      iconTheme: _buildIconTheme(),
      dividerTheme: _buildDividerTheme(),
      progressIndicatorTheme: _buildProgressIndicatorTheme(),
      snackBarTheme: _buildSnackBarTheme(),
      bottomSheetTheme: _buildBottomSheetTheme(),
      dialogTheme: _buildDialogTheme(),
    );
  }

  static ColorScheme _buildColorScheme() {
    return const ColorScheme.dark(
      primary: AppColors.primaryLight,
      secondary: AppColors.accentGreen,
      tertiary: AppColors.primaryDark,
      surface: AppColors.primaryDark,
      onPrimary: AppColors.primaryDark,
      onSecondary: AppColors.neutralLight,
      onTertiary: AppColors.neutralLight,
      onSurface: AppColors.neutralLight,
      error: AppColors.error,
      onError: AppColors.neutralLight,
    );
  }

  static TextTheme _buildTextTheme() {
    return const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppDimensions.fontSizeXXXL,
        fontWeight: FontWeight.bold,
        color: AppColors.neutralLight,
        letterSpacing: -1.0,
      ),
      displayMedium: TextStyle(
        fontSize: AppDimensions.fontSizeXXL,
        fontWeight: FontWeight.w600,
        color: AppColors.neutralLight,
        letterSpacing: -0.5,
      ),
      displaySmall: TextStyle(
        fontSize: AppDimensions.fontSizeXL,
        fontWeight: FontWeight.w600,
        color: AppColors.neutralLight,
      ),
      headlineLarge: TextStyle(
        fontSize: AppDimensions.fontSizeL,
        fontWeight: FontWeight.w600,
        color: AppColors.neutralLight,
      ),
      headlineMedium: TextStyle(
        fontSize: AppDimensions.fontSizeM,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      headlineSmall: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      titleLarge: TextStyle(
        fontSize: AppDimensions.fontSizeM,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      titleMedium: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      titleSmall: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      bodyLarge: TextStyle(
        fontSize: AppDimensions.fontSizeM,
        fontWeight: FontWeight.normal,
        color: AppColors.neutralLight,
      ),
      bodyMedium: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.normal,
        color: AppColors.neutralLight,
      ),
      bodySmall: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.normal,
        color: AppColors.neutralLight,
      ),
      labelLarge: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      labelMedium: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
      labelSmall: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.w500,
        color: AppColors.neutralLight,
      ),
    );
  }

  static AppBarTheme _buildAppBarTheme() {
    return const AppBarTheme(
      backgroundColor: AppColors.primaryDark,
      foregroundColor: AppColors.neutralLight,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: AppDimensions.fontSizeL,
        fontWeight: FontWeight.w600,
        color: AppColors.neutralLight,
      ),
      toolbarHeight: 80,
    );
  }

  static ElevatedButtonThemeData _buildElevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accentGreen,
        foregroundColor: AppColors.neutralLight,
        elevation: 4,
        shadowColor: AppColors.primaryDarkTransparent,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingL,
          vertical: AppDimensions.spacingM,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        ),
        textStyle: const TextStyle(
          fontSize: AppDimensions.fontSizeM,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static OutlinedButtonThemeData _buildOutlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryLight,
        side: const BorderSide(color: AppColors.primaryLight, width: 2),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingL,
          vertical: AppDimensions.spacingM,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        ),
        textStyle: const TextStyle(
          fontSize: AppDimensions.fontSizeM,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static TextButtonThemeData _buildTextButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accentGreen,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingM,
          vertical: AppDimensions.spacingS,
        ),
        textStyle: const TextStyle(
          fontSize: AppDimensions.fontSizeM,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static InputDecorationTheme _buildInputDecorationTheme() {
    return InputDecorationTheme(
      filled: true,
      fillColor: AppColors.primaryDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.accentGreen, width: 3),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      contentPadding: const EdgeInsets.all(AppDimensions.spacingM),
      labelStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeS,
        color: AppColors.neutralLight,
      ),
      hintStyle: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        color: AppColors.neutralLight.withValues(alpha: 0.7),
      ),
    );
  }

  static CardThemeData _buildCardTheme() {
    return CardThemeData(
      color: AppColors.primaryDark,
      elevation: 8,
      shadowColor: AppColors.primaryDarkTransparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusL),
      ),
    );
  }

  static IconThemeData _buildIconTheme() {
    return const IconThemeData(
      color: AppColors.primaryLight,
      size: AppDimensions.iconSizeM,
    );
  }

  static DividerThemeData _buildDividerTheme() {
    return const DividerThemeData(
      color: AppColors.primaryLight,
      thickness: 2,
      space: AppDimensions.spacingM,
    );
  }

  static ProgressIndicatorThemeData _buildProgressIndicatorTheme() {
    return const ProgressIndicatorThemeData(
      color: AppColors.accentGreen,
      linearTrackColor: AppColors.primaryLight,
    );
  }

  static SnackBarThemeData _buildSnackBarTheme() {
    return SnackBarThemeData(
      backgroundColor: AppColors.primaryLight,
      contentTextStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeS,
        color: AppColors.primaryDark,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
      ),
      behavior: SnackBarBehavior.floating,
    );
  }

  static BottomSheetThemeData _buildBottomSheetTheme() {
    return const BottomSheetThemeData(
      backgroundColor: AppColors.primaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.borderRadiusL),
        ),
      ),
    );
  }

  static DialogThemeData _buildDialogTheme() {
    return DialogThemeData(
      backgroundColor: AppColors.primaryDark,
      elevation: 16,
      shadowColor: AppColors.primaryDarkTransparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusL),
      ),
      titleTextStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeL,
        fontWeight: FontWeight.w600,
        color: AppColors.neutralLight,
      ),
      contentTextStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeM,
        color: AppColors.neutralLight,
      ),
    );
  }
}
