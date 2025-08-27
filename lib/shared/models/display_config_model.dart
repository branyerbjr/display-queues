class DisplayConfigModel {
  final String id;
  final String name;
  final String platformType; // 'windows', 'android', 'web'
  final String templateType;
  final Map<String, dynamic> templateConfig;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  DisplayConfigModel({
    required this.id,
    required this.name,
    required this.platformType,
    required this.templateType,
    required this.templateConfig,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DisplayConfigModel.fromJson(Map<String, dynamic> json) {
    return DisplayConfigModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      platformType: json['platformType'] ?? '',
      templateType: json['templateType'] ?? '',
      templateConfig: json['templateConfig'] ?? {},
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'platformType': platformType,
      'templateType': templateType,
      'templateConfig': templateConfig,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  // Getters para configuración de plantilla
  int get columnsCount => templateConfig['columnsCount'] ?? 2;
  List<String> get columnHeaders =>
      List<String>.from(templateConfig['columnHeaders'] ?? []);
  Map<String, String> get statusMapping =>
      Map<String, String>.from(templateConfig['statusMapping'] ?? {});
  bool get showPriority => templateConfig['showPriority'] ?? true;
  bool get showDepartment => templateConfig['showDepartment'] ?? false;
  int get maxTicketsPerColumn => templateConfig['maxTicketsPerColumn'] ?? 8;

  // Configuraciones específicas por plataforma
  bool get isWindows => platformType == 'windows';
  bool get isAndroid => platformType == 'android';
  bool get isWeb => platformType == 'web';

  // Configuraciones optimizadas por plataforma
  int get optimalColumnsCount {
    switch (platformType) {
      case 'windows':
        return 3; // Pantallas grandes de escritorio
      case 'android':
        return 2; // TV Android
      case 'web':
        return 2; // Web responsive
      default:
        return 2;
    }
  }

  int get optimalMaxTicketsPerColumn {
    switch (platformType) {
      case 'windows':
        return 12; // Más tickets en pantallas grandes
      case 'android':
        return 8; // TV Android
      case 'web':
        return 10; // Web responsive
      default:
        return 8;
    }
  }

  String get platformDisplayName {
    switch (platformType) {
      case 'windows':
        return 'Windows/PC';
      case 'android':
        return 'Android TV';
      case 'web':
        return 'Web Browser';
      default:
        return 'Desconocido';
    }
  }
}
