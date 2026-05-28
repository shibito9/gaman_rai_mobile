/// Modelo de contrato leído desde Excel (ya normalizado)
class ContractModel {
  final String contrato;
  final double monto;
  final DateTime? fechaOperacion;
  final String documento;
  final String nombre;
  final String familia;
  final String productoDescripcion;
  final String productoPesoTotal;
  final String contratoEstado;
  final String joyeria;
  final String ciudad;
  final String creadoPor;
  final String periodo;

  ContractModel({
    required this.contrato,
    required this.monto,
    this.fechaOperacion,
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

  /// Crea desde Map (desde SQLite o Excel)
  factory ContractModel.fromMap(Map<String, dynamic> map) {
    return ContractModel(
      contrato: map['contrato'] as String,
      monto: (map['monto'] as num).toDouble(),
      fechaOperacion: map['fechaOperacion'] != null
          ? DateTime.parse(map['fechaOperacion'] as String)
          : null,
      documento: map['documento'] as String,
      nombre: map['nombre'] as String,
      familia: map['familia'] as String,
      productoDescripcion: map['productoDescripcion'] as String,
      productoPesoTotal: map['productoPesoTotal'] as String,
      contratoEstado: map['contratoEstado'] as String,
      joyeria: map['joyeria'] as String,
      ciudad: map['ciudad'] as String,
      creadoPor: map['creadoPor'] as String,
      periodo: map['periodo'] as String,
    );
  }

  /// Convierte a Map (para guardar en SQLite)
  Map<String, dynamic> toMap() {
    return {
      'contrato': contrato,
      'monto': monto,
      'fechaOperacion': fechaOperacion?.toIso8601String(),
      'documento': documento,
      'nombre': nombre,
      'familia': familia,
      'productoDescripcion': productoDescripcion,
      'productoPesoTotal': productoPesoTotal,
      'contratoEstado': contratoEstado,
      'joyeria': joyeria,
      'ciudad': ciudad,
      'creadoPor': creadoPor,
      'periodo': periodo,
    };
  }

  /// Factory opcional para crear instancia vacía
  factory ContractModel.empty() {
    return ContractModel(
      contrato: '',
      monto: 0.0,
      documento: '',
      nombre: '',
      familia: '',
      productoDescripcion: '',
      productoPesoTotal: '',
      contratoEstado: '',
      joyeria: '',
      ciudad: '',
      creadoPor: '',
      periodo: '',
    );
  }

  /// Retorna true si el contrato está activo
  bool get isActive => contratoEstado.toUpperCase().contains('ACTIVO');

  /// Retorna true si el monto es mayor o igual al umbral
  bool isAboveThreshold(double threshold) => monto >= threshold;

  ContractModel copyWith({
    String? contrato,
    double? monto,
    DateTime? fechaOperacion,
    String? documento,
    String? nombre,
    String? familia,
    String? productoDescripcion,
    String? productoPesoTotal,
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
