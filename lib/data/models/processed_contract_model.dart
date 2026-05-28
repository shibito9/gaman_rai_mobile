/// Modelo de contrato diario ya procesado (para control de duplicados)
class ProcessedContractModel {
  final int? id;
  final String contrato;
  final int roiNumber;
  final String documento;
  final String cliente;
  final double monto;
  final DateTime? fechaOperacion;
  final DateTime? fechaReporte;
  final DateTime? createdAt;

  ProcessedContractModel({
    this.id,
    required this.contrato,
    required this.roiNumber,
    required this.documento,
    required this.cliente,
    required this.monto,
    this.fechaOperacion,
    this.fechaReporte,
    this.createdAt,
  });

  /// Crea desde Map (desde SQLite)
  factory ProcessedContractModel.fromMap(Map<String, dynamic> map) {
    return ProcessedContractModel(
      id: map['id'] as int?,
      contrato: map['contract'] as String,
      roiNumber: map['roi_number'] as int,
      documento: map['document'] as String,
      cliente: map['client'] as String,
      monto: (map['amount'] as num).toDouble(),
      fechaOperacion: map['operation_date'] != null
          ? DateTime.parse(map['operation_date'] as String)
          : null,
      fechaReporte: map['report_date'] != null
          ? DateTime.parse(map['report_date'] as String)
          : null,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  /// Convierte a Map (para guardar en SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'contract': contrato,
      'roi_number': roiNumber,
      'document': documento,
      'client': cliente,
      'amount': monto,
      'operation_date': fechaOperacion?.toIso8601String(),
      'report_date': fechaReporte?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
    };
  }

  ProcessedContractModel copyWith({
    int? id,
    String? contrato,
    int? roiNumber,
    String? documento,
    String? cliente,
    double? monto,
    DateTime? fechaOperacion,
    DateTime? fechaReporte,
    DateTime? createdAt,
  }) {
    return ProcessedContractModel(
      id: id ?? this.id,
      contrato: contrato ?? this.contrato,
      roiNumber: roiNumber ?? this.roiNumber,
      documento: documento ?? this.documento,
      cliente: cliente ?? this.cliente,
      monto: monto ?? this.monto,
      fechaOperacion: fechaOperacion ?? this.fechaOperacion,
      fechaReporte: fechaReporte ?? this.fechaReporte,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
