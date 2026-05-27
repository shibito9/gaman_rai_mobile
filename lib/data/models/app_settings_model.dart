/// Modelo de configuración de la aplicación
class AppSettingsModel {
  final String analystName;
  final String branch;
  final String city;
  final String companyName;
  final double threshold;
  final int lastRoiNumber;
  final DateTime createdAt;
  final DateTime updatedAt;

  AppSettingsModel({
    required this.analystName,
    required this.branch,
    required this.city,
    required this.companyName,
    required this.threshold,
    required this.lastRoiNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  /// TODO: Implementar fromMap para crear desde SQLite
  factory AppSettingsModel.fromMap(Map<String, dynamic> map) {
    // TODO: Implementar lógica de mapeo desde SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar toMap para guardar en SQLite
  Map<String, dynamic> toMap() {
    // TODO: Implementar lógica de mapeo a SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar copyWith para inmutabilidad
  AppSettingsModel copyWith({
    String? analystName,
    String? branch,
    String? city,
    String? companyName,
    double? threshold,
    int? lastRoiNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppSettingsModel(
      analystName: analystName ?? this.analystName,
      branch: branch ?? this.branch,
      city: city ?? this.city,
      companyName: companyName ?? this.companyName,
      threshold: threshold ?? this.threshold,
      lastRoiNumber: lastRoiNumber ?? this.lastRoiNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
