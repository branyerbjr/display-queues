import 'technician_model.dart';

class TicketModel {
  final String id;
  final String ticketNumber;
  final String? customerName;
  final String department;
  final String status;
  final int priority;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final TechnicianModel? assignedTechnician;
  final String? notes;

  TicketModel({
    required this.id,
    required this.ticketNumber,
    this.customerName,
    required this.department,
    required this.status,
    required this.priority,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.assignedTechnician,
    this.notes,
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      id: json['id'] ?? '',
      ticketNumber: json['ticketNumber'] ?? '',
      customerName: json['customerName'],
      department: json['department'] ?? '',
      status: json['status'] ?? '',
      priority: json['priority'] ?? 1,
      createdAt: DateTime.parse(json['createdAt']),
      startedAt: json['startedAt'] != null
          ? DateTime.parse(json['startedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      assignedTechnician: json['assignedTechnician'] != null
          ? TechnicianModel.fromJson(json['assignedTechnician'])
          : null,
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ticketNumber': ticketNumber,
      'customerName': customerName,
      'department': department,
      'status': status,
      'priority': priority,
      'createdAt': createdAt.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'assignedTechnician': assignedTechnician?.toJson(),
      'notes': notes,
    };
  }

  TicketModel copyWith({
    String? id,
    String? ticketNumber,
    String? customerName,
    String? department,
    String? status,
    int? priority,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
    TechnicianModel? assignedTechnician,
    String? notes,
  }) {
    return TicketModel(
      id: id ?? this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      customerName: customerName ?? this.customerName,
      department: department ?? this.department,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      assignedTechnician: assignedTechnician ?? this.assignedTechnician,
      notes: notes ?? this.notes,
    );
  }

  // Getters para UI
  String get displayText {
    if (customerName != null && customerName!.isNotEmpty) {
      return '$ticketNumber -> $customerName';
    }
    return ticketNumber;
  }

  String get priorityText {
    switch (priority) {
      case 1:
        return 'Normal';
      case 2:
        return 'Media';
      case 3:
        return 'Alta';
      case 4:
        return 'Crítica';
      default:
        return 'Normal';
    }
  }

  bool get isPriority => priority > 1;
  bool get isWaiting => status == 'waiting';
  bool get isInProgress => status == 'in_progress';
  bool get isCompleted => status == 'completed';

  // Getter para el nombre del técnico asignado
  String get assignedTechnicianName {
    if (assignedTechnician != null) {
      return assignedTechnician!.shortName;
    }
    return 'Pendiente';
  }

  // Getter para el departamento del técnico
  String get assignedTechnicianDepartment {
    if (assignedTechnician != null) {
      return assignedTechnician!.departmentShort;
    }
    return department;
  }
}
