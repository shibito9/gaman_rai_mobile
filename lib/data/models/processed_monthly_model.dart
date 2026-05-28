/// Modelo de cliente/periodo mensual ya procesado (para control de duplicados)
class ProcessedMonthlyModel {
  final int? id;
  final String documento;
  final String periodo;
  final String documentPeriodKey;
  final int roiNumber;
  final String cliente;
  final double montoTotal;
  final String contratosTexto;
  final DateTime? createdAt;

  ProcessedMonthlyModel({
    this.id,
    required this.documento,
    required this.periodo,
    required this.documentPeriodKey,
    required this.roiNumber,
    required this.cliente,
    required this.montoTotal,
    required this.contratosTexto,
    this.createdAt,
  });

  /// Crea desde Map (desde SQLite)
  factory ProcessedMonthlyModel.fromMap(Map<String, dynamic> map) {
    return ProcessedMonthlyModel(
      id: map['id'] as int?,
      documento: map['document'] as String,
      periodo: map['period'] as String,
      documentPeriodKey: map['document_period_key'] as String,
      roiNumber: map['roi_number'] as int,
      cliente: map['client'] as String,
      montoTotal: (map['total_amount'] as num).toDouble(),
      contratosTexto: map['contracts_text'] as String,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  /// Convierte a Map (para guardar en SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'document': documento,
      'period': periodo,
      'document_period_key': documentPeriodKey,
      'roi_number': roiNumber,
      'client': cliente,
      'total_amount': montoTotal,
      'contracts_text': contratosTexto,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  ProcessedMonthlyModel copyWith({
    int? id,
    String? documento,
    String? periodo,
    String? documentPeriodKey,
    int? roiNumber,
    String? cliente,
    double? montoTotal,
    String? contratosTexto,
    DateTime? createdAt,
  }) {
    return ProcessedMonthlyModel(
      id: id ?? this.id,
      documento: documento ?? this.documento,
      periodo: periodo ?? this.periodo,
      documentPeriodKey: documentPeriodKey ?? this.documentPeriodKey,
      roiNumber: roiNumber ?? this.roiNumber,
      cliente: cliente ?? this.cliente,
      montoTotal: montoTotal ?? this.montoTotal,
      contratosTexto: contratosTexto ?? this.contratosTexto,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
