class TechnicianModel {
  final String fullName;
  final String title;
  final String department;
  final String location;
  final String employeeNumber;
  final String? rfidId;

  TechnicianModel({
    required this.fullName,
    required this.title,
    required this.department,
    required this.location,
    required this.employeeNumber,
    this.rfidId,
  });

  factory TechnicianModel.fromJson(Map<String, dynamic> json) {
    return TechnicianModel(
      fullName: json['fullName'] ?? '',
      title: json['title'] ?? '',
      department: json['department'] ?? '',
      location: json['location'] ?? '',
      employeeNumber: json['employeeNumber'] ?? '',
      rfidId: json['rfidId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'title': title,
      'department': department,
      'location': location,
      'employeeNumber': employeeNumber,
      'rfidId': rfidId,
    };
  }

  TechnicianModel copyWith({
    String? fullName,
    String? title,
    String? department,
    String? location,
    String? employeeNumber,
    String? rfidId,
  }) {
    return TechnicianModel(
      fullName: fullName ?? this.fullName,
      title: title ?? this.title,
      department: department ?? this.department,
      location: location ?? this.location,
      employeeNumber: employeeNumber ?? this.employeeNumber,
      rfidId: rfidId ?? this.rfidId,
    );
  }

  // Getters para UI
  String get displayName => fullName;
  String get shortName {
    final names = fullName.split(' ');
    if (names.length >= 2) {
      return '${names[0]} ${names[1]}';
    }
    return fullName;
  }

  String get departmentShort {
    if (department.contains(' - ')) {
      return department.split(' - ').last;
    }
    return department;
  }
}
