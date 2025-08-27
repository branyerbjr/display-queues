import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:window_manager/window_manager.dart';
import 'package:display/core/index.dart';
import 'package:display/modules/index.dart';
import 'package:display/shared/utils/platform_detector.dart';

void main() async {
  // Asegurar que Flutter esté inicializado antes de configurar SystemChrome
  WidgetsFlutterBinding.ensureInitialized();

  // Configurar window_manager solo si no estamos en web
  if (!PlatformDetector().isWeb) {
    await windowManager.ensureInitialized();
    // Configurar pantalla completa antes de ejecutar la app
    await _setFullscreen();
  }

  runApp(const DisplayApp());
}

/// Configurar pantalla completa y orientación usando window_manager
Future<void> _setFullscreen() async {
  // Configurar orientación
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  // Configurar la ventana para pantalla completa
  await windowManager.setFullScreen(true);
  await windowManager.setAlwaysOnTop(true);

  // Mantener la barra de título pero ocultar solo el título
  // Esto permite mantener los botones de minimizar, maximizar y cerrar
  await windowManager.setTitleBarStyle(TitleBarStyle.normal);

  // Configurar el tamaño mínimo de la ventana
  await windowManager.setMinimumSize(const Size(1024, 768));

  // Centrar la ventana en la pantalla
  await windowManager.center();

  // Configurar el título de la ventana
  await windowManager.setTitle('Sistema de Pantallas de Turnos');
}

class DisplayApp extends StatelessWidget {
  const DisplayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema de Pantallas de Turnos',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DisplayHome(),
    );
  }
}

class DisplayHome extends StatefulWidget {
  const DisplayHome({super.key});

  @override
  State<DisplayHome> createState() => _DisplayHomeState();
}

class _DisplayHomeState extends State<DisplayHome> {
  @override
  void initState() {
    super.initState();
    // Configurar pantalla completa al arrancar solo si no estamos en web
    if (!PlatformDetector().isWeb) {
      _setFullscreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return const ConnectionScreen();
  }
}
