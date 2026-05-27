/// Utilidades para normalización de texto
class TextNormalizer {
  /// Normaliza texto: elimina espacios extras, convierte a mayúsculas
  static String normalize(String text) {
    return text.trim().toUpperCase();
  }
  
  /// Normaliza el nombre de una columna para comparación
  static String normalizeColumnName(String columnName) {
    return columnName.trim().toLowerCase().replaceAll(' ', '_');
  }
  
  /// TODO: Implementar normalización de documentos
  /// Normaliza números de documento eliminando caracteres especiales
  static String normalizeDocument(String document) {
    // TODO: Implementar lógica de normalización de documentos
    return document.trim();
  }
  
  /// TODO: Implementar generación de claves compuestas
  /// Genera una clave única a partir de múltiples campos
  static String generateKey(List<String> parts) {
    // TODO: Implementar lógica de generación de claves
    return parts.join('_');
  }
  
  /// TODO: Implementar sanitización de texto para PDF
  /// Sanitiza texto para evitar errores en generación de PDF
  static String sanitizeForPdf(String text) {
    // TODO: Implementar lógica de sanitización
    return text;
  }
}
