import 'package:display/shared/models/technician_model.dart';

class CerroVerdeData {
  // Técnicos reales de Cerro Verde
  static final List<TechnicianModel> technicians = [
    TechnicianModel(
      fullName: "AARON RONY ROSAS BRAVO",
      title: "Tecnico IV Perforadora",
      department: "810 - Ops Mine-Surface",
      location: "Cerro Verde",
      employeeNumber: "0060064073",
      rfidId: "RFID001",
    ),
    TechnicianModel(
      fullName: "ABAD VILCA MAMANI",
      title: "Tecnico V Lixiviacion",
      department: "812 - Operations SXEW",
      location: "Cerro Verde",
      employeeNumber: "0060019483",
      rfidId: "RFID002",
    ),
    TechnicianModel(
      fullName: "ABDEL MARIO ALBERTO HUAMAN MOLINA",
      title: "Ingeniero Junior Operaciones Mina II",
      department: "810 - Ops Mine-Surface",
      location: "Cerro Verde",
      employeeNumber: "0061001640",
      rfidId: "RFID003",
    ),
    TechnicianModel(
      fullName: "ABDEL MILTO CONDORI ALVAREZ",
      title: "Ingeniero Soluciones Informaticas II",
      department: "317 - MIS",
      location: "Cerro Verde",
      employeeNumber: "0060063091",
      rfidId: "RFID004",
    ),
    TechnicianModel(
      fullName: "ABDON CARLOS ARCE AREVALO",
      title: "Tecnico III Camion",
      department: "810 - Ops Mine-Surface",
      location: "Cerro Verde",
      employeeNumber: "0060021298",
      rfidId: "RFID005",
    ),
    TechnicianModel(
      fullName: "AARON HIDALGO GUERRA",
      title: "Practicante",
      department: "016 - Exploration / Geology",
      location: "Cerro Verde",
      employeeNumber: "0061007254",
      rfidId: "RFID006",
    ),
    TechnicianModel(
      fullName: "AARON SIMON FABIAN CALDERON CUMPA",
      title: "Becario",
      department: "016 - Exploration / Geology",
      location: "Cerro Verde",
      employeeNumber: "0061028823",
      rfidId: "RFID007",
    ),
  ];

  // Departamentos principales
  static final List<String> departments = [
    "810 - Ops Mine-Surface",
    "812 - Operations SXEW",
    "317 - MIS",
    "016 - Exploration / Geology",
  ];

  // Ubicaciones
  static final List<String> locations = ["Cerro Verde"];

  // Obtener técnico aleatorio
  static TechnicianModel getRandomTechnician() {
    final random = DateTime.now().millisecondsSinceEpoch % technicians.length;
    return technicians[random];
  }

  // Obtener técnicos por departamento
  static List<TechnicianModel> getTechniciansByDepartment(String department) {
    return technicians.where((t) => t.department == department).toList();
  }

  // Obtener técnicos disponibles (no asignados a turnos)
  static List<TechnicianModel> getAvailableTechnicians() {
    return technicians;
  }
}
