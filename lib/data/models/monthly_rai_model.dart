/// Modelo de RAI continuo/mensual
class MonthlyRaiModel {
  final String roiNumber;
  final String documento;
  final String cliente;
  final String periodo;
  final List<String> contratos;
  final String contratosTexto;
  final String fechasTexto;
  final double montoTotal;
  final String joyeria;
  final String ciudad;
  final String descripcionJoyas;
  final List<String> familias;
  final String clienteFrecuente;
  final String operacionesVigentes;
  final String? observaciones;
  final DateTime fechaReporte;
  final String? pdfPath;

  MonthlyRaiModel({
    required this.roiNumber,
    required this.documento,
    required this.cliente,
    required this.periodo,
    required this.contratos,
    required this.contratosTexto,
    required this.fechasTexto,
    required this.montoTotal,
    required this.joyeria,
    required this.ciudad,
    required this.descripcionJoyas,
    required this.familias,
    required this.clienteFrecuente,
    required this.operacionesVigentes,
    this.observaciones,
    required this.fechaReporte,
    this.pdfPath,
  });

  /// TODO: Implementar fromMap para crear desde SQLite
  factory MonthlyRaiModel.fromMap(Map<String, dynamic> map) {
    // TODO: Implementar lógica de mapeo desde SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar toMap para guardar en SQLite
  Map<String, dynamic> toMap() {
    // TODO: Implementar lógica de mapeo a SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar copyWith para inmutabilidad
  MonthlyRaiModel copyWith({
    String? roiNumber,
    String? documento,
    String? cliente,
    String? periodo,
    List<String>? contratos,
    String? contratosTexto,
    String? fechasTexto,
    double? montoTotal,
    String? joyeria,
    String? ciudad,
    String? descripcionJoyas,
    List<String>? familias,
    String? clienteFrecuente,
    String? operacionesVigentes,
    String? observaciones,
    DateTime? fechaReporte,
    String? pdfPath,
  }) {
    return MonthlyRaiModel(
      roiNumber: roiNumber ?? this.roiNumber,
      documento: documento ?? this.documento,
      cliente: cliente ?? this.cliente,
      periodo: periodo ?? this.periodo,
      contratos: contratos ?? this.contratos,
      contratosTexto: contratosTexto ?? this.contratosTexto,
      fechasTexto: fechasTexto ?? this.fechasTexto,
      montoTotal: montoTotal ?? this.montoTotal,
      joyeria: joyeria ?? this.joyeria,
      ciudad: ciudad ?? this.ciudad,
      descripcionJoyas: descripcionJoyas ?? this.descripcionJoyas,
      familias: familias ?? this.familias,
      clienteFrecuente: clienteFrecuente ?? this.clienteFrecuente,
      operacionesVigentes: operacionesVigentes ?? this.operacionesVigentes,
      observaciones: observaciones ?? this.observaciones,
      fechaReporte: fechaReporte ?? this.fechaReporte,
      pdfPath: pdfPath ?? this.pdfPath,
    );
  }
}
