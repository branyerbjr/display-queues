import 'package:display/shared/models/ticket_model.dart';
import 'package:display/shared/models/technician_model.dart';
import '../cerro_verde_data.dart';
import 'dart:math';

class TIDefaultScenario {
  static const Map<String, dynamic> config = {
    'name': 'Cerro Verde - Escenario Normal',
    'description': 'Escenario estándar para Cerro Verde',
    'waitingTickets': 8,
    'inProgressTickets': 3,
    'departments': [
      '810 - Ops Mine-Surface',
      '812 - Operations SXEW',
      '317 - MIS',
      '016 - Exploration / Geology',
    ],
    'refreshInterval': 5000,
  };

  static List<TicketModel> generateTickets() {
    final random = Random();
    final tickets = <TicketModel>[];

    // Generar turnos en espera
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
          priority: random.nextInt(3) + 1, // 1-3 para prioridades normales
          assignedTechnician: null, // En espera, no hay técnico asignado
          createdAt: DateTime.now().subtract(
            Duration(minutes: random.nextInt(120)),
          ),
        ),
      );
    }

    // Generar turnos en progreso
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
          priority: random.nextInt(3) + 1,
          assignedTechnician:
              CerroVerdeData.getRandomTechnician(), // Técnico real asignado
          createdAt: DateTime.now().subtract(
            Duration(minutes: random.nextInt(60)),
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
    ];
    return names[Random().nextInt(names.length)];
  }
}
