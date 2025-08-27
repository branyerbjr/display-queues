import 'package:flutter/material.dart';
import 'package:display/core/index.dart';
import 'package:display/shared/index.dart';
import 'package:display/modules/queue_display/queue_display_screen.dart';

class WaitingScreen extends StatefulWidget {
  const WaitingScreen({super.key});

  @override
  State<WaitingScreen> createState() => _WaitingScreenState();
}

class _WaitingScreenState extends State<WaitingScreen> {
  final ConnectionManager _connectionManager = ConnectionManager();
  bool _isTransmissionStarted = false;

  @override
  void initState() {
    super.initState();
    _checkTransmissionStatus();
  }

  void _checkTransmissionStatus() {
    // Simular verificación del estado de transmisión
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && !_isTransmissionStarted) {
        setState(() {
          _isTransmissionStarted = true;
        });
        _navigateToQueueDisplay();
      }
    });
  }

  void _navigateToQueueDisplay() {
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const QueueDisplayScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutralLight,
      body: SafeArea(
        child: Column(
          children: [
            // Header con Expanded para que se ajuste automáticamente
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryDarkTransparent,
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.hourglass_empty,
                        size: 48,
                        color: AppColors.neutralLight,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Pantalla Conectada',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.neutralLight,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Esperando instrucciones del administrador',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.neutralLight.withValues(alpha: 0.8),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Contenido principal con Expanded para que se ajuste automáticamente
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildMainContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icono de espera grande
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDarkTransparent,
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Icon(
            Icons.hourglass_empty,
            size: 60,
            color: AppColors.neutralLight,
          ),
        ),
        const SizedBox(height: 48),

        // Mensaje principal
        Text(
          'Pantalla Conectada',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryDark,
            letterSpacing: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),

        // Mensaje de espera
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.primaryLight.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Text(
            'Esperando instrucciones del administrador para mostrar la información de colas',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 32),

        // Estado de conexión
        StreamBuilder<String>(
          stream: _connectionManager.connectionStatusStream,
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const SizedBox.shrink();

            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: _getStatusColor(snapshot.data!),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: _getStatusColor(
                      snapshot.data!,
                    ).withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _getStatusIcon(snapshot.data!),
                    color: AppColors.neutralLight,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    snapshot.data!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.neutralLight,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    if (status == 'Conectado') {
      return AppColors.success;
    } else if (status == 'Desconectado') {
      return AppColors.error;
    } else {
      return AppColors.neutralGray;
    }
  }

  IconData _getStatusIcon(String status) {
    if (status == 'Conectado') {
      return Icons.check_circle;
    } else if (status == 'Desconectado') {
      return Icons.cancel;
    } else {
      return Icons.info_outline;
    }
  }
}
