import 'package:flutter/material.dart';
import 'package:display/core/theme/light_theme.dart';
import 'package:display/core/theme/dark_theme.dart';

class AppTheme {
  static ThemeData get lightTheme => LightTheme.theme;
  static ThemeData get darkTheme => DarkTheme.theme;
}
