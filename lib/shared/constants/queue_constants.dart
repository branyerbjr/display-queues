class QueueConstants {
  // Estados de conexión
  static const String detectingConnection = 'Detectando conexión...';
  static const String connecting = 'Conectando...';
  static const String connected = 'Conectado';
  static const String waitingForAdmin =
      'Esperando instrucciones del administrador';
  static const String readyToDisplay = 'Pantalla lista para transmitir';
  static const String connectionError = 'Error de conexión';
  static const String disconnected = 'Desconectado';

  // Estados de tickets
  static const String waitingStatus = 'EN ESPERA';
  static const String inProgressStatus = 'EN ATENCIÓN';
  static const String completedStatus = 'COMPLETADO';
  static const String cancelledStatus = 'CANCELADO';
  static const String priorityStatus = 'PRIORIDAD';

  // Tipos de plantillas
  static const String templateBasic = 'basic';
  static const String templatePriority = 'priority';
  static const String templateDepartment = 'department';
  static const String templateCompact = 'compact';

  // Configuración de pantallas
  static const int maxVisibleTickets = 10;
  static const int refreshIntervalMs = 3000;

  // Colores de prioridad
  static const int priorityHighColor = 0xFFFF4444; // Rojo
  static const int priorityMediumColor = 0xFFFF8800; // Naranja
  static const int priorityNormalColor = 0xFF4CAF50; // Verde

  // Tipos de plataforma
  static const String platformWindows = 'windows';
  static const String platformAndroid = 'android';
  static const String platformWeb = 'web';

  // Configuraciones por plataforma
  static const Map<String, Map<String, dynamic>> platformConfigs = {
    'windows': {
      'columns': 3,
      'maxTickets': 12,
      'refreshInterval': 2000,
      'showAnimations': true,
    },
    'android': {
      'columns': 2,
      'maxTickets': 8,
      'refreshInterval': 4000,
      'showAnimations': false,
    },
    'web': {
      'columns': 2,
      'maxTickets': 10,
      'refreshInterval': 3000,
      'showAnimations': true,
    },
  };
}
