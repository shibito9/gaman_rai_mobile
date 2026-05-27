/// Constantes específicas para el proceso RAI
class RaiConstants {
  RaiConstants._();

  // Valores por defecto
  static const double defaultThreshold = 7000000;
  static const String defaultCompanyName = 'Negocios del Cesar SAS';
  static const String defaultBranch = '434-BUENA';
  static const String defaultCity = 'MEDELLIN';

  // Tipos de RAI
  static const String dailyRaiType = 'daily_monto';
  static const String monthlyRaiType = 'monthly_continuo';

  // Descripciones por defecto
  static const String defaultDailyDescription =
      'Contrato de compraventa con pacto de retroventa igual o mayor a \$7.000.000';
  static const String defaultMonthlyDescription =
      'Contratos de compraventa con pacto de retroventa continuos igual o mayor a \$7.000.000';

  // Columnas obligatorias normalizadas
  static const List<String> requiredExcelColumns = [
    'contrato',
    'monto',
    'fecha_operacion',
    'documento',
    'nombre',
    'familia',
  ];

  // Alias de columnas (nombre original -> nombre normalizado)
  static const Map<String, String> columnAliases = {
    'contrato_secuencia': 'contrato',
    'contrato_valor': 'monto',
    'documento_cliente': 'documento',
    'cliente': 'nombre',
    'fecha_operacion': 'fecha_operacion',
    'familia': 'familia',
    'producto_descripcion': 'producto_descripcion',
    'producto_peso_total': 'producto_peso_total',
    'contrato_estado': 'contrato_estado',
    'joyeria': 'joyeria',
    'ciudad': 'ciudad',
    'creado_por': 'creado_por',
  };
}
