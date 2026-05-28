/// Modelo de registro RAI diario (para vista previa, PDF e historial)
class RaiRecordModel {
  final int? id;
  final int roiNumber;
  final String contrato;
  final String cliente;
  final String documento;
  final DateTime? fechaOperacion;
  final double monto;
  final String joyeria;
  final String ciudad;
  final String descripcionOperacion;
  final String descripcionJoyas;
  final String clienteFrecuente;
  final String operacionesVigentes;
  final String? observaciones;
  final DateTime? fechaReporte;
  final String? pdfPath;

  RaiRecordModel({
    this.id,
    required this.roiNumber,
    required this.contrato,
    required this.cliente,
    required this.documento,
    this.fechaOperacion,
    required this.monto,
    required this.joyeria,
    required this.ciudad,
    required this.descripcionOperacion,
    required this.descripcionJoyas,
    required this.clienteFrecuente,
    required this.operacionesVigentes,
    this.observaciones,
    this.fechaReporte,
    this.pdfPath,
  });

  /// Crea desde Map (desde SQLite)
  factory RaiRecordModel.fromMap(Map<String, dynamic> map) {
    return RaiRecordModel(
      id: map['id'] as int?,
      roiNumber: map['roi_number'] as int,
      contrato: map['contrato'] as String,
      cliente: map['cliente'] as String,
      documento: map['documento'] as String,
      fechaOperacion: map['fecha_operacion'] != null
          ? DateTime.parse(map['fecha_operacion'] as String)
          : null,
      monto: (map['monto'] as num).toDouble(),
      joyeria: map['joyeria'] as String,
      ciudad: map['ciudad'] as String,
      descripcionOperacion: map['descripcion_operacion'] as String,
      descripcionJoyas: map['descripcion_joyas'] as String,
      clienteFrecuente: map['cliente_frecuente'] as String,
      operacionesVigentes: map['operaciones_vigentes'] as String,
      observaciones: map['observaciones'] as String?,
      fechaReporte: map['fecha_reporte'] != null
          ? DateTime.parse(map['fecha_reporte'] as String)
          : null,
      pdfPath: map['pdf_path'] as String?,
    );
  }

  /// Convierte a Map (para guardar en SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'roi_number': roiNumber,
      'contrato': contrato,
      'cliente': cliente,
      'documento': documento,
      'fecha_operacion': fechaOperacion?.toIso8601String(),
      'monto': monto,
      'joyeria': joyeria,
      'ciudad': ciudad,
      'descripcion_operacion': descripcionOperacion,
      'descripcion_joyas': descripcionJoyas,
      'cliente_frecuente': clienteFrecuente,
      'operaciones_vigentes': operacionesVigentes,
      'observaciones': observaciones,
      'fecha_reporte': fechaReporte?.toIso8601String(),
      'pdf_path': pdfPath,
    };
  }

  /// Retorna el tipo de RAI
  String get type => 'daily_monto';

  RaiRecordModel copyWith({
    int? id,
    int? roiNumber,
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
      id: id ?? this.id,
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
