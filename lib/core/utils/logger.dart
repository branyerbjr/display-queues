import 'package:flutter/foundation.dart';

/// Sistema de logging centralizado para el proyecto
class AppLogger {
  static const String _tag = '[DISPLAY]';

  /// Log de información general
  static void info(String message) {
    if (kDebugMode) {
      print('$_tag ℹ️ $message');
    }
  }

  /// Log de éxito
  static void success(String message) {
    if (kDebugMode) {
      print('$_tag ✅ $message');
    }
  }

  /// Log de advertencia
  static void warning(String message) {
    if (kDebugMode) {
      print('$_tag ⚠️ $message');
    }
  }

  /// Log de error
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('$_tag ❌ $message');
      if (error != null) {
        print('$_tag Error: $error');
      }
      if (stackTrace != null) {
        print('$_tag StackTrace: $stackTrace');
      }
    }
  }

  /// Log de conexión
  static void connection(String message) {
    if (kDebugMode) {
      print('$_tag 🔌 $message');
    }
  }

  /// Log de transmisión
  static void transmission(String message) {
    if (kDebugMode) {
      print('$_tag 📡 $message');
    }
  }

  /// Log de datos
  static void data(String message) {
    if (kDebugMode) {
      print('$_tag 📊 $message');
    }
  }

  /// Log de plataforma
  static void platform(String message) {
    if (kDebugMode) {
      print('$_tag 🖥️ $message');
    }
  }
}
