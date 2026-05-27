/// Modelo de registro RAI diario
class RaiRecordModel {
  final String roiNumber;
  final String contrato;
  final String cliente;
  final String documento;
  final DateTime fechaOperacion;
  final double monto;
  final String joyeria;
  final String ciudad;
  final String descripcionOperacion;
  final String descripcionJoyas;
  final String clienteFrecuente;
  final String operacionesVigentes;
  final String? observaciones;
  final DateTime fechaReporte;
  final String? pdfPath;

  RaiRecordModel({
    required this.roiNumber,
    required this.contrato,
    required this.cliente,
    required this.documento,
    required this.fechaOperacion,
    required this.monto,
    required this.joyeria,
    required this.ciudad,
    required this.descripcionOperacion,
    required this.descripcionJoyas,
    required this.clienteFrecuente,
    required this.operacionesVigentes,
    this.observaciones,
    required this.fechaReporte,
    this.pdfPath,
  });

  /// TODO: Implementar fromMap para crear desde SQLite
  factory RaiRecordModel.fromMap(Map<String, dynamic> map) {
    // TODO: Implementar lógica de mapeo desde SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar toMap para guardar en SQLite
  Map<String, dynamic> toMap() {
    // TODO: Implementar lógica de mapeo a SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar copyWith para inmutabilidad
  RaiRecordModel copyWith({
    String? roiNumber,
    String? contrato,
    String? cliente,
    String? documento,
    DateTime? fechaOperacion,
    double? monto,
    String? joyeria,
    String? ciudad,
    String? descripcionOperacion,
    String? descripcionJoyas,
    String? clienteFrecuente,
    String? operacionesVigentes,
    String? observaciones,
    DateTime? fechaReporte,
    String? pdfPath,
  }) {
    return RaiRecordModel(
      roiNumber: roiNumber ?? this.roiNumber,
      contrato: contrato ?? this.contrato,
      cliente: cliente ?? this.cliente,
      documento: documento ?? this.documento,
      fechaOperacion: fechaOperacion ?? this.fechaOperacion,
      monto: monto ?? this.monto,
      joyeria: joyeria ?? this.joyeria,
      ciudad: ciudad ?? this.ciudad,
      descripcionOperacion: descripcionOperacion ?? this.descripcionOperacion,
      descripcionJoyas: descripcionJoyas ?? this.descripcionJoyas,
      clienteFrecuente: clienteFrecuente ?? this.clienteFrecuente,
      operacionesVigentes: operacionesVigentes ?? this.operacionesVigentes,
      observaciones: observaciones ?? this.observaciones,
      fechaReporte: fechaReporte ?? this.fechaReporte,
      pdfPath: pdfPath ?? this.pdfPath,
    );
  }
}
