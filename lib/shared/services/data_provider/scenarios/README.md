# Sistema de Escenarios - Pantallas de Colas

Este directorio contiene los escenarios de prueba para el sistema de pantallas de colas. Cada escenario define su propia configuración y lógica de generación de tickets.

## Escenarios Disponibles

### 1. TI Default (`ti_default.dart`)
- **Descripción**: Escenario estándar para departamento de TI
- **Características**:
  - 8 tickets en espera
  - 3 tickets en atención
  - 12 tickets completados
  - Departamentos: Soporte, Desarrollo, Infraestructura
  - Prioridades: Baja, Media, Alta
  - Muestra nombre, departamento y tiempo
  - Ordenamiento por prioridad habilitado

### 2. TI Busy (`ti_busy.dart`)
- **Descripción**: Escenario para departamento de TI con alta carga de trabajo
- **Características**:
  - 25 tickets en espera
  - 12 tickets en atención
  - 45 tickets completados
  - Departamentos: Soporte, Desarrollo, Infraestructura, Seguridad
  - Prioridades: Baja, Media, Alta, Crítica
  - Muestra nombre, departamento y tiempo
  - Ordenamiento por prioridad habilitado

## Cómo Agregar un Nuevo Escenario

### Paso 1: Crear el archivo del escenario
Crea un nuevo archivo en este directorio, por ejemplo: `mi_escenario_ti.dart`

### Paso 2: Implementar la clase del escenario
```dart
import 'package:display/shared/models/ticket_model.dart';
import 'dart:math';

class MiEscenarioTI {
  static const Map<String, dynamic> config = {
    'name': 'Mi Escenario TI',
    'description': 'Descripción de mi escenario',
    'waitingTickets': 10,
    'inProgressTickets': 5,
    'completedTickets': 20,
    'departments': ['Soporte', 'Desarrollo'],
    'priorityLevels': ['Baja', 'Media', 'Alta'],
    'refreshInterval': 3000,
    
    // Configuración de plantilla personalizable
    'sortByPriority': true,
    'showCustomerName': true,
    'showDepartment': true,
    'showTime': true,
    
    // Configuración personalizada de columnas
    'columns': [
      {
        'title': 'En Espera',
        'status': 'waiting',
        'color': 0xFFFF9800, // Naranja
        'icon': 'schedule',
        'maxTickets': 10,
        'showPriority': true,
      },
      // ... más columnas
    ],
  };
  
  static List<TicketModel> generateTickets() {
    // Implementar lógica de generación de tickets
    final random = Random();
    final tickets = <TicketModel>[];
    
    // Generar tickets según la configuración
    // ...
    
    return tickets;
  }
}
```

### Paso 3: Agregar al índice
Actualiza `lib/shared/services/data_provider/scenarios/index.dart`:
```dart
export 'ti_default.dart';
export 'ti_busy.dart';
export 'mi_escenario_ti.dart'; // Agregar esta línea
```

### Paso 4: Registrar en ScenarioManager
Actualiza `lib/shared/services/data_provider/scenario_manager.dart`:
```dart
// En el switch de currentScenario
case 'mi_escenario_ti':
  return MiEscenarioTI.config;

// En el switch de getScenariosInfo
case 'mi_escenario_ti':
  info[scenario] = MiEscenarioTI.config['name'];
  break;

// En el switch de generateCurrentScenarioTickets
case 'mi_escenario_ti':
  return MiEscenarioTI.generateTickets();

// En el getter _scenarios
'mi_escenario_ti': MiEscenarioTI.config,
```

## Configuración de Plantillas

Cada escenario puede personalizar:

### Opciones Generales
- `sortByPriority`: Ordenar tickets por prioridad
- `showCustomerName`: Mostrar nombre del cliente
- `showDepartment`: Mostrar departamento
- `showTime`: Mostrar tiempo de creación

### Configuración de Columnas
- `title`: Título de la columna
- `status`: Estado de los tickets (waiting, in_progress, completed)
- `color`: Color hexadecimal de la columna
- `icon`: Nombre del icono (schedule, person, check_circle, queue, etc.)
- `maxTickets`: Número máximo de tickets a mostrar
- `showPriority`: Mostrar indicador de prioridad en esta columna

## Iconos Disponibles
- `schedule`: Reloj/calendario
- `person`: Persona
- `check_circle`: Círculo de verificación
- `queue`: Cola
- `priority_high`: Prioridad alta
- `access_time`: Tiempo de acceso

## Colores Recomendados
- **En Espera**: `0xFFFF9800` (Naranja)
- **En Atención**: `0xFF2196F3` (Azul)
- **Completados**: `0xFF4CAF50` (Verde)
- **Prioridad Alta**: `0xFFF44336` (Rojo)
- **Prioridad Media**: `0xFFFF9800` (Naranja)
- **Prioridad Crítica**: `0xFF9C27B0` (Púrpura)

## Consejos de Implementación

1. **Mantén consistencia**: Usa el mismo formato para todos los escenarios
2. **Prioridades**: Usa números del 1 al 5 (1 = Normal, 5 = Urgente)
3. **Estados**: Usa exactamente: 'waiting', 'in_progress', 'completed'
4. **Departamentos**: Mantén nombres cortos y claros
5. **Nombres**: Usa nombres realistas para el contexto del escenario

## Solución de Problemas

### Error: "type 'String' is not a subtype of type 'int'"
- Asegúrate de que `priority` sea un número entero, no un string
- Verifica que `maxTickets` sea un número entero

### Error: "Undefined name 'MiEscenario'"
- Verifica que el archivo esté exportado en `index.dart`
- Asegúrate de que la clase esté registrada en `ScenarioManager`

### Los tickets no se muestran
- Verifica que los estados coincidan exactamente: 'waiting', 'in_progress', 'completed'
- Asegúrate de que `generateTickets()` retorne una lista válida
