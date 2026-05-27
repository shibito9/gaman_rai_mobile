/// Modelo de procesamiento mensual (para control de duplicados)
class ProcessedMonthlyModel {
  final String documento;
  final String periodo;
  final String documentPeriodKey;
  final String roiNumber;
  final String cliente;
  final double montoTotal;
  final String contratosTexto;
  final DateTime createdAt;

  ProcessedMonthlyModel({
    required this.documento,
    required this.periodo,
    required this.documentPeriodKey,
    required this.roiNumber,
    required this.cliente,
    required this.montoTotal,
    required this.contratosTexto,
    required this.createdAt,
  });

  /// TODO: Implementar fromMap para crear desde SQLite
  factory ProcessedMonthlyModel.fromMap(Map<String, dynamic> map) {
    // TODO: Implementar lógica de mapeo desde SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar toMap para guardar en SQLite
  Map<String, dynamic> toMap() {
    // TODO: Implementar lógica de mapeo a SQLite
    throw UnimplementedError();
  }
}
