/// Modelo de configuración local de la aplicación
class AppSettingsModel {
  final int? id;
  final String analystName;
  final String branch;
  final String city;
  final String companyName;
  final double threshold;
  final int lastRoiNumber;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  AppSettingsModel({
    this.id,
    required this.analystName,
    required this.branch,
    required this.city,
    required this.companyName,
    required this.threshold,
    required this.lastRoiNumber,
    this.createdAt,
    this.updatedAt,
  });

  /// Crea desde Map (desde SQLite)
  factory AppSettingsModel.fromMap(Map<String, dynamic> map) {
    return AppSettingsModel(
      id: map['id'] as int?,
      analystName: map['analyst_name'] as String,
      branch: map['branch'] as String,
      city: map['city'] as String,
      companyName: map['company_name'] as String,
      threshold: (map['threshold'] as num).toDouble(),
      lastRoiNumber: map['last_roi_number'] as int,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }

  /// Convierte a Map (para guardar en SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'analyst_name': analystName,
      'branch': branch,
      'city': city,
      'company_name': companyName,
      'threshold': threshold,
      'last_roi_number': lastRoiNumber,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Factory para crear configuración con valores por defecto
  factory AppSettingsModel.defaultSettings() {
    final now = DateTime.now();
    return AppSettingsModel(
      analystName: '',
      branch: '434-BUENA',
      city: 'MEDELLIN',
      companyName: 'Negocios del Cesar SAS',
      threshold: 7000000,
      lastRoiNumber: 0,
      createdAt: now,
      updatedAt: now,
    );
  }

  AppSettingsModel copyWith({
    int? id,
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
      id: id ?? this.id,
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
