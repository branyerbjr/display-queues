import 'package:display/shared/models/ticket_model.dart';
import 'package:display/shared/models/technician_model.dart';
import 'package:display/shared/services/data_provider/cerro_verde_data.dart';
import 'dart:math';

class TIBusyScenario {
  static const Map<String, dynamic> config = {
    'name': 'Cerro Verde - Escenario Ocupado',
    'description': 'Escenario para Cerro Verde con alta carga de trabajo',
    'waitingTickets': 25,
    'inProgressTickets': 12,
    'departments': [
      '810 - Ops Mine-Surface',
      '812 - Operations SXEW',
      '317 - MIS',
      '016 - Exploration / Geology',
    ],
    'priorityLevels': ['Baja', 'Media', 'Alta', 'Crítica'],
    'refreshInterval': 3000,
  };

  static List<TicketModel> generateTickets() {
    final random = Random();
    final tickets = <TicketModel>[];

    // Generar turnos en espera (muchos más)
    for (int i = 1; i <= config['waitingTickets']; i++) {
      tickets.add(
        TicketModel(
          id: 'T${i.toString().padLeft(3, '0')}',
          ticketNumber: 'N${i.toString().padLeft(3, '0')}',
          customerName: _getRandomCustomerName(),
          department:
              config['departments'][random.nextInt(
                config['departments'].length,
              )],
          status: 'waiting',
          priority: random.nextInt(4) + 1, // 1-4 para prioridades
          assignedTechnician: null, // En espera, no hay técnico asignado
          createdAt: DateTime.now().subtract(
            Duration(minutes: random.nextInt(180)),
          ),
        ),
      );
    }

    // Generar turnos en progreso (más técnicos trabajando)
    for (int i = 1; i <= config['inProgressTickets']; i++) {
      tickets.add(
        TicketModel(
          id: 'T${(i + 100).toString().padLeft(3, '0')}',
          ticketNumber: 'N${(i + 100).toString().padLeft(3, '0')}',
          customerName: _getRandomCustomerName(),
          department:
              config['departments'][random.nextInt(
                config['departments'].length,
              )],
          status: 'in_progress',
          priority: random.nextInt(4) + 1,
          assignedTechnician:
              CerroVerdeData.getRandomTechnician(), // Técnico real asignado
          createdAt: DateTime.now().subtract(
            Duration(minutes: random.nextInt(90)),
          ),
        ),
      );
    }

    return tickets;
  }

  static String _getRandomCustomerName() {
    final names = [
      'Juan Pérez',
      'María García',
      'Carlos López',
      'Ana Martínez',
      'Luis Rodríguez',
      'Carmen Fernández',
      'Jorge González',
      'Isabel Torres',
      'Roberto Silva',
      'Patricia Ruiz',
      'Miguel Castro',
      'Laura Morales',
      'Fernando Herrera',
      'Sofia Vargas',
      'Diego Jiménez',
      'Valentina Rojas',
      'Andrés Moreno',
      'Camila Paredes',
      'Sebastián Fuentes',
      'Daniela Soto',
    ];
    return names[Random().nextInt(names.length)];
  }
}
