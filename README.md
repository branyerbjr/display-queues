# Sistema de Pantallas de Turnos - Flutter

Un sistema modular y escalable para gestionar pantallas de turnos en tiempo real, diseñado para funcionar en múltiples plataformas (Windows, Android, Web).

## 🏗️ Arquitectura del Proyecto

### Estructura de Directorios

```
lib/
├── core/                           # Núcleo del sistema
│   ├── constants/                  # Constantes globales
│   │   ├── app_colors.dart        # Paleta de colores
│   │   ├── app_dimensions.dart    # Dimensiones y espaciado
│   │   └── app_strings.dart       # Textos del sistema
│   ├── theme/                      # Sistema de temas
│   │   ├── app_theme.dart         # Tema principal
│   │   ├── light_theme.dart       # Tema claro
│   │   └── dark_theme.dart        # Tema oscuro
│   └── utils/                      # Utilidades del core
│       └── navigation_utils.dart  # Utilidades de navegación
├── shared/                         # Componentes compartidos
│   ├── constants/                  # Constantes específicas
│   │   └── queue_constants.dart   # Constantes del sistema de colas
│   ├── models/                     # Modelos de datos
│   │   ├── ticket_model.dart      # Modelo de ticket
│   │   └── display_config_model.dart # Configuración de pantalla
│   ├── services/                   # Servicios del sistema
│   │   ├── connection_manager.dart # Gestor de conexiones
│   │   └── data_provider/         # Proveedores de datos
│   │       ├── mock_data_provider.dart # Simulación de datos
│   │       ├── scenario_manager.dart   # Gestor de escenarios
│   │       └── scenarios/         # Configuraciones de escenarios
│   └── utils/                      # Utilidades compartidas
│       └── platform_detector.dart # Detector de plataforma
└── modules/                        # Módulos de la aplicación
    ├── connection/                 # Módulo de conexión
    │   ├── connection_screen.dart # Pantalla de conexión
    │   └── index.dart
    ├── waiting/                    # Módulo de espera
    │   ├── waiting_screen.dart    # Pantalla de espera
    │   └── index.dart
    ├── queue_display/              # Módulo de visualización
    │   ├── queue_display_screen.dart # Pantalla principal
    │   └── index.dart
    └── index.dart                  # Exportaciones de módulos
```

## 🚀 Características Principales

### 1. **Detección Automática de Plataforma**
- **Windows**: Configuración optimizada para pantallas grandes
- **Android**: Adaptación para dispositivos móviles y tablets
- **Web**: Interfaz responsive para navegadores

### 2. **Sistema de Conexión en Tiempo Real**
- **Estado de Conexión**: Detección → Conexión → Conectado → Esperando → Transmitiendo
- **URL Mágica**: Sistema de vinculación simple para pantallas
- **Gestión de Errores**: Manejo robusto de fallos de conexión

### 3. **Gestión de Colas Inteligente**
- **Tickets Prioritarios**: Sistema de prioridades visual
- **Columnas Organizadas**: En Espera, En Atención, Completados
- **Información Detallada**: Número, cliente, departamento, tiempo

### 4. **Escenarios de Prueba Configurables**
- **TI Default**: Escenario básico de soporte técnico
- **TI Busy**: Alto volumen de tickets
- **Hospital**: Sistema médico con urgencias
- **Banco**: Múltiples ventanillas bancarias
- **Retail**: Tienda minorista

## 🎨 Sistema de Temas

### Tema Claro (Predeterminado)
- **Colores Primarios**: Verde oscuro (#293E40) y verde claro (#80B6A1)
- **Colores de Estado**: Verde éxito, naranja advertencia, rojo error, azul info
- **Tipografía**: Sistema de tamaños escalable para pantallas grandes
- **Componentes**: Botones, campos, tarjetas con estilos consistentes

### Tema Oscuro
- Variante alternativa para entornos con poca luz

## 🔧 Configuración y Uso

### Requisitos
- Flutter 3.0+
- Dart 3.0+
- Soporte para Windows, Android y Web

### Instalación
```bash
flutter pub get
```

### Ejecución
```bash
# Desarrollo
flutter run

# Windows
flutter run -d windows

# Android
flutter run -d android

# Web
flutter run -d chrome
```

## 📱 Flujo de Usuario

### 1. **Pantalla de Conexión**
- Detección automática de plataforma
- Campo para URL de conexión
- Estado de conexión en tiempo real
- Botón de conexión con indicador de carga

### 2. **Pantalla de Espera**
- Confirmación de conexión exitosa
- Espera de instrucciones del administrador
- Información de plataforma detectada
- Botón de desconexión

### 3. **Pantalla de Visualización**
- Selector de escenario de prueba
- Columnas organizadas de tickets
- Información detallada de cada ticket
- Indicadores visuales de prioridad

## 🎭 Escenarios de Prueba

### Configuración de Escenarios
Cada escenario incluye:
- **Volumen de Tickets**: Cantidad de tickets en cada estado
- **Departamentos**: Lista de áreas de servicio
- **Probabilidad de Prioridad**: Porcentaje de tickets prioritarios
- **Nombres de Clientes**: Configurable por escenario
- **Intervalo de Actualización**: Frecuencia de refresco de datos

### Personalización
Los escenarios se pueden modificar fácilmente en `scenario_manager.dart`:
```dart
'custom_scenario': {
  'name': 'custom_scenario',
  'description': 'Descripción del escenario',
  'waitingTickets': 10,
  'inProgressTickets': 5,
  'completedTickets': 8,
  'departments': ['Depto1', 'Depto2'],
  'priorityChance': 0.3,
  'customerNames': true,
  'refreshInterval': 3000,
}
```

## 🔌 Integración con Backend

### Simulación Actual
- **MockDataProvider**: Genera datos simulados en tiempo real
- **ScenarioManager**: Gestiona diferentes configuraciones de prueba
- **Streams**: Sistema de eventos para actualizaciones en tiempo real

### Migración a Backend Real
Para reemplazar la simulación:
1. Implementar `RealWebSocketDataProvider`
2. Reemplazar `MockDataProvider` en `ConnectionManager`
3. Mantener la misma interfaz de streams
4. Configurar WebSocket real con Redis

## 📊 Métricas y Rendimiento

### Optimizaciones por Plataforma
- **Windows**: Refresco cada 2 segundos, máximo 12 tickets visibles
- **Android**: Refresco cada 3 segundos, máximo 8 tickets visibles
- **Web**: Refresco cada 4 segundos, máximo 10 tickets visibles

### Gestión de Memoria
- **Streams**: Limpieza automática al cambiar de pantalla
- **Widgets**: Reconstrucción eficiente con `StreamBuilder`
- **Modelos**: Inmutabilidad para optimización de Flutter

## 🧪 Testing

### Estructura de Tests
```
test/
├── unit/                           # Tests unitarios
├── widget/                         # Tests de widgets
└── integration/                    # Tests de integración
```

### Ejecución de Tests
```bash
# Todos los tests
flutter test

# Tests específicos
flutter test test/unit/
flutter test test/widget/
```

## 🚀 Próximos Pasos

### Funcionalidades Planificadas
1. **Panel de Administración**: Control remoto de pantallas
2. **Templates Avanzados**: Más opciones de visualización
3. **Analytics**: Métricas de uso y rendimiento
4. **Notificaciones**: Sistema de alertas en tiempo real
5. **Backup**: Sincronización offline/online

### Mejoras Técnicas
1. **Caching**: Almacenamiento local de datos
2. **Compresión**: Optimización de transferencia de datos
3. **Seguridad**: Autenticación y autorización
4. **Logging**: Sistema de logs estructurado

## 📝 Contribución

### Estándares de Código
- **Líneas por Archivo**: 200-300 líneas máximo
- **Modularización**: Separación clara de responsabilidades
- **Documentación**: Comentarios en español
- **Naming**: Convenciones consistentes de Flutter

### Flujo de Desarrollo
1. Crear rama para nueva funcionalidad
2. Implementar siguiendo estándares del proyecto
3. Tests unitarios y de widgets
4. Revisión de código
5. Merge a rama principal

## 📄 Licencia

Este proyecto es propiedad de la empresa y está destinado para uso interno.

---

**Desarrollado con ❤️ usando Flutter y Dart**
