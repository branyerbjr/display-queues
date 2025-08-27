import 'package:flutter/material.dart';
import 'package:display/core/constants/app_colors.dart';
import 'package:display/core/constants/app_dimensions.dart';

class LightTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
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
    return const ColorScheme.light(
      primary: AppColors.primaryDark,
      secondary: AppColors.primaryLight,
      tertiary: AppColors.accentGreen,
      surface: AppColors.neutralLight,
      onPrimary: AppColors.neutralLight,
      onSecondary: AppColors.primaryDark,
      onTertiary: AppColors.neutralLight,
      onSurface: AppColors.primaryDark,
      error: AppColors.error,
      onError: AppColors.neutralLight,
    );
  }

  static TextTheme _buildTextTheme() {
    return const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppDimensions.fontSizeXXXL,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryDark,
        letterSpacing: -1.0,
      ),
      displayMedium: TextStyle(
        fontSize: AppDimensions.fontSizeXXL,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryDark,
        letterSpacing: -0.5,
      ),
      displaySmall: TextStyle(
        fontSize: AppDimensions.fontSizeXL,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
      ),
      headlineLarge: TextStyle(
        fontSize: AppDimensions.fontSizeL,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
      ),
      headlineMedium: TextStyle(
        fontSize: AppDimensions.fontSizeM,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      headlineSmall: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      titleLarge: TextStyle(
        fontSize: AppDimensions.fontSizeM,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      titleMedium: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      titleSmall: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      bodyLarge: TextStyle(
        fontSize: AppDimensions.fontSizeM,
        fontWeight: FontWeight.normal,
        color: AppColors.primaryDark,
      ),
      bodyMedium: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.normal,
        color: AppColors.primaryDark,
      ),
      bodySmall: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.normal,
        color: AppColors.primaryDark,
      ),
      labelLarge: TextStyle(
        fontSize: AppDimensions.fontSizeS,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      labelMedium: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
      ),
      labelSmall: TextStyle(
        fontSize: AppDimensions.fontSizeXS,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryDark,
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
        backgroundColor: AppColors.primaryLight,
        foregroundColor: AppColors.primaryDark,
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
        foregroundColor: AppColors.primaryDark,
        side: const BorderSide(color: AppColors.primaryDark, width: 2),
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
        foregroundColor: AppColors.primaryLight,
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
      fillColor: AppColors.neutralGray,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.primaryLight, width: 3),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      contentPadding: const EdgeInsets.all(AppDimensions.spacingM),
      labelStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeS,
        color: AppColors.primaryDark,
      ),
      hintStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeS,
        color: AppColors.primaryDarkTransparent,
      ),
    );
  }

  static CardThemeData _buildCardTheme() {
    return CardThemeData(
      color: AppColors.neutralLight,
      elevation: 8,
      shadowColor: AppColors.primaryDarkTransparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusL),
      ),
    );
  }

  static IconThemeData _buildIconTheme() {
    return const IconThemeData(
      color: AppColors.primaryDark,
      size: AppDimensions.iconSizeM,
    );
  }

  static DividerThemeData _buildDividerTheme() {
    return const DividerThemeData(
      color: AppColors.neutralGray,
      thickness: 2,
      space: AppDimensions.spacingM,
    );
  }

  static ProgressIndicatorThemeData _buildProgressIndicatorTheme() {
    return const ProgressIndicatorThemeData(
      color: AppColors.primaryLight,
      linearTrackColor: AppColors.neutralGray,
    );
  }

  static SnackBarThemeData _buildSnackBarTheme() {
    return SnackBarThemeData(
      backgroundColor: AppColors.primaryDark,
      contentTextStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeS,
        color: AppColors.neutralLight,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusM),
      ),
      behavior: SnackBarBehavior.floating,
    );
  }

  static BottomSheetThemeData _buildBottomSheetTheme() {
    return const BottomSheetThemeData(
      backgroundColor: AppColors.neutralLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.borderRadiusL),
        ),
      ),
    );
  }

  static DialogThemeData _buildDialogTheme() {
    return DialogThemeData(
      backgroundColor: AppColors.neutralLight,
      elevation: 16,
      shadowColor: AppColors.primaryDarkTransparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusL),
      ),
      titleTextStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeL,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
      ),
      contentTextStyle: const TextStyle(
        fontSize: AppDimensions.fontSizeM,
        color: AppColors.primaryDark,
      ),
    );
  }
}
