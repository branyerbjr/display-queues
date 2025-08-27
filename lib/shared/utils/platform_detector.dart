import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:display/core/index.dart';

/// Detector de plataforma para adaptar el comportamiento según el entorno
class PlatformDetector {
  static final PlatformDetector _instance = PlatformDetector._internal();
  factory PlatformDetector() => _instance;
  PlatformDetector._internal();

  String? _detectedPlatform;
  Map<String, dynamic>? _platformConfig;

  // Detectar la plataforma actual
  String detectPlatform() {
    if (_detectedPlatform != null) return _detectedPlatform!;

    if (kIsWeb) {
      _detectedPlatform = 'web';
    } else if (Platform.isWindows) {
      _detectedPlatform = 'windows';
    } else if (Platform.isAndroid) {
      _detectedPlatform = 'android';
    } else {
      _detectedPlatform = 'web'; // Fallback
    }

    AppLogger.platform('Plataforma detectada: $_detectedPlatform');
    return _detectedPlatform!;
  }

  // Obtener configuración de la plataforma
  Map<String, dynamic> getPlatformConfig() {
    if (_platformConfig != null) return _platformConfig!;

    final platform = detectPlatform();
    _platformConfig = _getDefaultConfigForPlatform(platform);

    return _platformConfig!;
  }

  // Configuraciones por defecto por plataforma
  Map<String, dynamic> _getDefaultConfigForPlatform(String platform) {
    switch (platform) {
      case 'windows':
        return {
          'platformType': 'windows',
          'columnsCount': 3,
          'maxTicketsPerColumn': 12,
          'refreshInterval': 2000,
          'showAnimations': true,
          'fontSize': 'large',
          'showPriority': true,
          'showDepartment': true,
          'templateType': 'priority',
        };
      case 'android':
        return {
          'platformType': 'android',
          'columnsCount': 2,
          'maxTicketsPerColumn': 8,
          'refreshInterval': 4000,
          'showAnimations': false,
          'fontSize': 'medium',
          'showPriority': true,
          'showDepartment': false,
          'templateType': 'basic',
        };
      case 'web':
        return {
          'platformType': 'web',
          'columnsCount': 2,
          'maxTicketsPerColumn': 10,
          'refreshInterval': 3000,
          'showAnimations': true,
          'fontSize': 'medium',
          'showPriority': true,
          'showDepartment': true,
          'templateType': 'department',
        };
      default:
        return {
          'platformType': 'web',
          'columnsCount': 2,
          'maxTicketsPerColumn': 8,
          'refreshInterval': 3000,
          'showAnimations': true,
          'fontSize': 'medium',
          'showPriority': true,
          'showDepartment': false,
          'templateType': 'basic',
        };
    }
  }

  // Obtener información de la plataforma
  String getPlatformDisplayName() {
    final platform = detectPlatform();
    switch (platform) {
      case 'windows':
        return 'Windows/PC';
      case 'android':
        return 'Android TV';
      case 'web':
        return 'Web Browser';
      default:
        return 'Desconocido';
    }
  }

  // Verificar si es una plataforma específica
  bool get isWindows => detectPlatform() == 'windows';
  bool get isAndroid => detectPlatform() == 'android';
  bool get isWeb => detectPlatform() == 'web';

  // Obtener características específicas de la plataforma
  bool get supportsAnimations {
    final config = getPlatformConfig();
    return config['showAnimations'] ?? true;
  }

  int get optimalColumnsCount {
    final config = getPlatformConfig();
    return config['columnsCount'] ?? 2;
  }

  int get optimalMaxTicketsPerColumn {
    final config = getPlatformConfig();
    return config['maxTicketsPerColumn'] ?? 8;
  }

  int get optimalRefreshInterval {
    final config = getPlatformConfig();
    return config['refreshInterval'] ?? 3000;
  }

  // Limpiar cache (útil para testing)
  void clearCache() {
    _detectedPlatform = null;
    _platformConfig = null;
  }
}
