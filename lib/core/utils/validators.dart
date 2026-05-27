/// Utilidades para validación
class Validators {
  /// Valida que el archivo tenga extensión XLSX
  static bool isValidExcelFile(String fileName) {
    final extension = fileName.toLowerCase().split('.').last;
    return extension == 'xlsx';
  }
  
  /// Valida que todas las columnas requeridas estén presentes
  static bool validateRequiredColumns(
    List<String> availableColumns,
    List<String> requiredColumns,
  ) {
    final normalizedAvailable = availableColumns
        .map((col) => col.toLowerCase().trim())
        .toSet();
    
    for (final required in requiredColumns) {
      if (!normalizedAvailable.contains(required.toLowerCase().trim())) {
        return false;
      }
    }
    return true;
  }
  
  /// Retorna las columnas faltantes
  static List<String> getMissingColumns(
    List<String> availableColumns,
    List<String> requiredColumns,
  ) {
    final normalizedAvailable = availableColumns
        .map((col) => col.toLowerCase().trim())
        .toSet();
    
    final missing = <String>[];
    for (final required in requiredColumns) {
      if (!normalizedAvailable.contains(required.toLowerCase().trim())) {
        missing.add(required);
      }
    }
    return missing;
  }
  
  /// TODO: Implementar validación de monto mínimo
  /// Valida que el monto cumpla con el umbral mínimo
  static bool isValidAmount(double amount, double threshold) {
    // TODO: Implementar lógica de validación
    return amount >= threshold;
  }
  
  /// TODO: Implementar validación de formato de documento
  /// Valida el formato de un documento de identidad
  static bool isValidDocument(String document) {
    // TODO: Implementar lógica de validación
    return document.isNotEmpty;
  }
}
