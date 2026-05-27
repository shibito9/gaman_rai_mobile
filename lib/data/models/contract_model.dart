/// Modelo de contrato leído desde Excel
class ContractModel {
  final String contrato;
  final double monto;
  final DateTime fechaOperacion;
  final String documento;
  final String nombre;
  final String familia;
  final String productoDescripcion;
  final double productoPesoTotal;
  final String contratoEstado;
  final String joyeria;
  final String ciudad;
  final String creadoPor;
  final String periodo;

  ContractModel({
    required this.contrato,
    required this.monto,
    required this.fechaOperacion,
    required this.documento,
    required this.nombre,
    required this.familia,
    required this.productoDescripcion,
    required this.productoPesoTotal,
    required this.contratoEstado,
    required this.joyeria,
    required this.ciudad,
    required this.creadoPor,
    required this.periodo,
  });

  /// TODO: Implementar fromMap para crear desde datos de Excel
  factory ContractModel.fromMap(Map<String, dynamic> map) {
    // TODO: Implementar lógica de mapeo desde Excel
    throw UnimplementedError();
  }

  /// TODO: Implementar toMap para guardar en SQLite
  Map<String, dynamic> toMap() {
    // TODO: Implementar lógica de mapeo a SQLite
    throw UnimplementedError();
  }

  /// TODO: Implementar copyWith para inmutabilidad
  ContractModel copyWith({
    String? contrato,
    double? monto,
    DateTime? fechaOperacion,
    String? documento,
    String? nombre,
    String? familia,
    String? productoDescripcion,
    double? productoPesoTotal,
    String? contratoEstado,
    String? joyeria,
    String? ciudad,
    String? creadoPor,
    String? periodo,
  }) {
    return ContractModel(
      contrato: contrato ?? this.contrato,
      monto: monto ?? this.monto,
      fechaOperacion: fechaOperacion ?? this.fechaOperacion,
      documento: documento ?? this.documento,
      nombre: nombre ?? this.nombre,
      familia: familia ?? this.familia,
      productoDescripcion: productoDescripcion ?? this.productoDescripcion,
      productoPesoTotal: productoPesoTotal ?? this.productoPesoTotal,
      contratoEstado: contratoEstado ?? this.contratoEstado,
      joyeria: joyeria ?? this.joyeria,
      ciudad: ciudad ?? this.ciudad,
      creadoPor: creadoPor ?? this.creadoPor,
      periodo: periodo ?? this.periodo,
    );
  }
}
