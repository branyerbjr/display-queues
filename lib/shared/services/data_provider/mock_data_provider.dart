import 'dart:async';
import 'package:display/core/index.dart';
import 'package:display/shared/constants/index.dart';
import 'package:display/shared/models/index.dart';
import 'package:display/shared/utils/index.dart';
import 'scenario_manager.dart';

/// Proveedor de datos simulado para desarrollo y pruebas
/// Fácil de reemplazar con un proveedor real (WebSocket, API, etc.)
class MockDataProvider {
  // Controladores de streams
  final StreamController<List<TicketModel>> _ticketsController =
      StreamController<List<TicketModel>>.broadcast();
  final StreamController<String> _connectionStatusController =
      StreamController<String>.broadcast();

  // Gestores
  final ScenarioManager _scenarioManager = ScenarioManager();
  final PlatformDetector _platformDetector = PlatformDetector();

  // Estado interno
  bool _isConnected = false;
  bool _isTransmitting = false;
  Timer? _refreshTimer;

  // Getters para streams
  Stream<List<TicketModel>> get ticketsStream => _ticketsController.stream;
  Stream<String> get connectionStatusStream =>
      _connectionStatusController.stream;

  // Conectar (simulado)
  Future<bool> connect(String connectionUrl) async {
    AppLogger.connection('Conectando a: $connectionUrl');

    // Simular proceso de conexión
    _connectionStatusController.add(QueueConstants.detectingConnection);
    await Future.delayed(const Duration(seconds: 1));

    _connectionStatusController.add(QueueConstants.connecting);
    await Future.delayed(const Duration(seconds: 2));

    if (connectionUrl.isNotEmpty) {
      _isConnected = true;
      _connectionStatusController.add(QueueConstants.connected);

      // Esperar instrucciones del admin
      await Future.delayed(const Duration(seconds: 1));
      _connectionStatusController.add(QueueConstants.waitingForAdmin);

      AppLogger.success(
        'Conexión exitosa - Plataforma: ${_platformDetector.detectPlatform()}',
      );
      return true;
    } else {
      _connectionStatusController.add(QueueConstants.connectionError);
      AppLogger.error('Error de conexión: URL vacía');
      return false;
    }
  }

  // Desconectar
  void disconnect() {
    _isConnected = false;
    _isTransmitting = false;
    _refreshTimer?.cancel();
    _connectionStatusController.add(QueueConstants.disconnected);
    AppLogger.connection('Desconectado');
  }

  // Iniciar transmisión
  void startTransmission() {
    // En modo de desarrollo, permitir transmisión sin conexión previa
    if (!_isConnected) {
      AppLogger.warning(
        'No hay conexión previa, pero iniciando transmisión en modo desarrollo',
      );
      // Simular conexión exitosa para desarrollo
      _isConnected = true;
    }

    _isTransmitting = true;
    _connectionStatusController.add(QueueConstants.readyToDisplay);
    AppLogger.transmission('Transmisión iniciada');

    // Configurar timer de actualización según la plataforma
    final platformConfig = _platformDetector.getPlatformConfig();
    final refreshInterval = platformConfig['refreshInterval'] ?? 3000;

    _refreshTimer = Timer.periodic(Duration(milliseconds: refreshInterval), (
      timer,
    ) {
      if (_isTransmitting) {
        _updateTickets();
      }
    });

    // Primera actualización inmediata
    _updateTickets();
  }

  // Detener transmisión
  void stopTransmission() {
    _isTransmitting = false;
    _refreshTimer?.cancel();
    AppLogger.transmission('Transmisión detenida');
  }

  // Cambiar escenario
  void setScenario(String scenarioName) {
    _scenarioManager.setScenario(scenarioName);
    AppLogger.info('Escenario cambiado a: $scenarioName');

    // Actualizar tickets si está transmitiendo
    if (_isTransmitting) {
      _updateTickets();
    }
  }

  // Obtener escenarios disponibles
  List<String> get availableScenarios => _scenarioManager.availableScenarios;

  // Obtener escenario actual
  String get currentScenario => _scenarioManager.currentScenario['name'];

  // Obtener información de escenarios
  Map<String, String> getScenariosInfo() => _scenarioManager.getScenariosInfo();

  // Actualizar tickets
  void _updateTickets() {
    if (!_isTransmitting) return;

    try {
      final tickets = _scenarioManager.generateCurrentScenarioTickets();

      // Enviar tickets al stream
      _ticketsController.add(tickets);

      final waitingCount = tickets.where((t) => t.status == 'waiting').length;
      final inProgressCount = tickets
          .where((t) => t.status == 'in_progress')
          .length;
      final completedCount = tickets
          .where((t) => t.status == 'completed')
          .length;

      AppLogger.info(
        'Tickets actualizados: $waitingCount esperando, $inProgressCount en atención, $completedCount completados',
      );
    } catch (e) {
      AppLogger.error('Error al generar tickets: $e');
    }
  }

  // Obtener tickets por estado
  Future<List<TicketModel>> getTicketsByStatus(String status) async {
    final allTickets = _scenarioManager.generateCurrentScenarioTickets();
    return allTickets.where((ticket) => ticket.status == status).toList();
  }

  // Obtener tickets de prioridad
  Future<List<TicketModel>> getPriorityTickets() async {
    final allTickets = _scenarioManager.generateCurrentScenarioTickets();
    return allTickets.where((ticket) => ticket.isPriority).toList();
  }

  // Obtener configuración de la plataforma
  Map<String, dynamic> getPlatformConfig() {
    return _platformDetector.getPlatformConfig();
  }

  // Obtener información de la plataforma
  String getPlatformInfo() {
    final config = _platformDetector.getPlatformConfig();

    return '''
🖥️ Plataforma: ${_platformDetector.getPlatformDisplayName()}
📊 Columnas: ${config['columnsCount']}
🎫 Max tickets por columna: ${config['maxTicketsPerColumn']}
🔄 Intervalo de actualización: ${config['refreshInterval']}ms
🎭 Escenario actual: ${_scenarioManager.currentScenario['description']}
    ''';
  }

  // Limpiar recursos
  void dispose() {
    _refreshTimer?.cancel();
    _ticketsController.close();
    _connectionStatusController.close();
  }
}
