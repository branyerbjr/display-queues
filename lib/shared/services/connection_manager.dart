import 'package:display/core/index.dart';
import 'package:display/shared/models/index.dart';
import 'package:display/shared/services/data_provider/index.dart';

/// Gestor central de conexiones para el sistema de pantallas
/// Actúa como fachada para el proveedor de datos (mock o real)
class ConnectionManager {
  // Proveedor de datos (por defecto mock, pero fácil de cambiar)
  final MockDataProvider _mockDataProvider = MockDataProvider();

  // Estado de la conexión
  bool _isConnected = false;
  String _currentConnectionUrl = '';

  // Getters para streams
  Stream<List<TicketModel>> get ticketsStream =>
      _mockDataProvider.ticketsStream;
  Stream<String> get connectionStatusStream =>
      _mockDataProvider.connectionStatusStream;

  // Conectar
  Future<bool> connect(String connectionUrl) async {
    try {
      _currentConnectionUrl = connectionUrl;
      final success = await _mockDataProvider.connect(connectionUrl);

      if (success) {
        _isConnected = true;
        AppLogger.success('Conexión establecida exitosamente');
      } else {
        _isConnected = false;
        AppLogger.error('Fallo en la conexión');
      }

      return success;
    } catch (e) {
      AppLogger.error('Error durante la conexión', e);
      _isConnected = false;
      return false;
    }
  }

  // Desconectar
  void disconnect() {
    _mockDataProvider.disconnect();
    _isConnected = false;
    _currentConnectionUrl = '';
    AppLogger.connection('Desconectado del sistema');
  }

  // Iniciar transmisión
  void startTransmission() {
    // En modo de desarrollo, permitir transmisión sin conexión previa
    // para facilitar las pruebas del mock data
    if (!_isConnected) {
      AppLogger.warning('No hay conexión previa, pero iniciando transmisión en modo desarrollo');
      // Simular conexión exitosa para desarrollo
      _isConnected = true;
    }

    _mockDataProvider.startTransmission();
    AppLogger.transmission('Transmisión iniciada');
  }

  // Detener transmisión
  void stopTransmission() {
    _mockDataProvider.stopTransmission();
    AppLogger.transmission('Transmisión detenida');
  }

  // Cambiar escenario
  void setScenario(String scenarioName) {
    _mockDataProvider.setScenario(scenarioName);
  }

  // Obtener escenarios disponibles
  List<String> get availableScenarios => _mockDataProvider.availableScenarios;

  // Obtener escenario actual
  String get currentScenario => _mockDataProvider.currentScenario;

  // Obtener información de escenarios
  Map<String, String> getScenariosInfo() =>
      _mockDataProvider.getScenariosInfo();

  // Obtener información de la plataforma
  String getPlatformInfo() => _mockDataProvider.getPlatformInfo();

  // Verificar estado de conexión
  bool get isConnected => _isConnected;

  // Obtener URL de conexión actual
  String get currentConnectionUrl => _currentConnectionUrl;

  // Obtener tickets por estado
  Future<List<TicketModel>> getTicketsByStatus(String status) async {
    return await _mockDataProvider.getTicketsByStatus(status);
  }

  // Obtener tickets de prioridad
  Future<List<TicketModel>> getPriorityTickets() async {
    return await _mockDataProvider.getPriorityTickets();
  }

  // Limpiar recursos
  void dispose() {
    _mockDataProvider.dispose();
  }
}
