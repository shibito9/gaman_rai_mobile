/// Constantes específicas para el proceso RAI
class RaiConstants {
  // Umbral mínimo por defecto para RAI
  static const double defaultThreshold = 7000000;
  
  // Nombres de columnas requeridas en el Excel
  static const List<String> requiredColumns = [
    'contrato_secuencia',
    'contrato_valor',
    'fecha_operacion',
    'documento_cliente',
    'cliente',
    'familia',
    'producto_descripcion',
    'producto_peso_total',
    'contrato_estado',
    'joyeria',
    'ciudad',
    'creado_por',
  ];
  
  // Alias internos para columnas
  static const Map<String, String> columnAliases = {
    'contrato_secuencia': 'contrato',
    'contrato_valor': 'monto',
    'documento_cliente': 'documento',
    'cliente': 'nombre',
    'fecha_operacion': 'fechaOperacion',
    'familia': 'familia',
  };
  
  // Tipos de RAI
  static const String raiTypeDaily = 'daily';
  static const String raiTypeMonthly = 'monthly';
  
  // Opciones de cliente frecuente
  static const String clientNew = 'Nuevo';
  static const String clientFrequent = 'Frecuente';
  
  // Opciones de operaciones vigentes
  static const String operationsYes = 'SI';
  static const String operationsNo = 'NO';
}
