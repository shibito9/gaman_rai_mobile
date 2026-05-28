/// Modelo de RAI continuo/mensual
class MonthlyRaiModel {
  final int? id;
  final int roiNumber;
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
  final DateTime? fechaReporte;
  final String? pdfPath;

  MonthlyRaiModel({
    this.id,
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
    this.fechaReporte,
    this.pdfPath,
  });

  /// Crea desde Map (desde SQLite)
  factory MonthlyRaiModel.fromMap(Map<String, dynamic> map) {
    return MonthlyRaiModel(
      id: map['id'] as int?,
      roiNumber: map['roi_number'] as int,
      documento: map['documento'] as String,
      cliente: map['cliente'] as String,
      periodo: map['periodo'] as String,
      contratos: (map['contratos'] as String).split('|'),
      contratosTexto: map['contratos_texto'] as String,
      fechasTexto: map['fechas_texto'] as String,
      montoTotal: (map['monto_total'] as num).toDouble(),
      joyeria: map['joyeria'] as String,
      ciudad: map['ciudad'] as String,
      descripcionJoyas: map['descripcion_joyas'] as String,
      familias: (map['familias'] as String).split('|'),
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
      'documento': documento,
      'cliente': cliente,
      'periodo': periodo,
      'contratos': contratos.join('|'),
      'contratos_texto': contratosTexto,
      'fechas_texto': fechasTexto,
      'monto_total': montoTotal,
      'joyeria': joyeria,
      'ciudad': ciudad,
      'descripcion_joyas': descripcionJoyas,
      'familias': familias.join('|'),
      'cliente_frecuente': clienteFrecuente,
      'operaciones_vigentes': operacionesVigentes,
      'observaciones': observaciones,
      'fecha_reporte': fechaReporte?.toIso8601String(),
      'pdf_path': pdfPath,
    };
  }

  /// Retorna el tipo de RAI
  String get type => 'monthly_continuo';

  /// Retorna clave compuesta documento_periodo
  String get documentPeriodKey => '${documento}_$periodo';

  MonthlyRaiModel copyWith({
    int? id,
    int? roiNumber,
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
      id: id ?? this.id,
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
