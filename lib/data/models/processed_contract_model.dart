/// Modelo de contrato procesado (para control de duplicados)
class ProcessedContractModel {
  final String contrato;
  final String roiNumber;
  final String documento;
  final String cliente;
  final double monto;
  final DateTime fechaOperacion;
  final DateTime fechaReporte;
  final DateTime createdAt;

  ProcessedContractModel({
    required this.contrato,
    required this.roiNumber,
    required this.documento,
    required this.cliente,
    required this.monto,
    required this.fechaOperacion,
    required this.fechaReporte,
    required this.createdAt,
  });

  /// TODO: Implementar fromMap para crear desde SQLite
  factory ProcessedContractModel.fromMap(Map<String, dynamic> map) {
    // TODO: Implementar lógica de mapeo desde SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar toMap para guardar en SQLite
  Map<String, dynamic> toMap() {
    // TODO: Implementar lógica de mapeo a SQLite
    throw UnimplementedError();
  }
}
