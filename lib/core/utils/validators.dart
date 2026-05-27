import '../constants/rai_constants.dart';

/// Utilidades para validación
class Validators {
  Validators._();

  /// Valida que el archivo tenga extensión .xlsx
  static bool isXlsxFile(String? path) {
    if (path == null || path.isEmpty) return false;
    return path.toLowerCase().endsWith('.xlsx');
  }

  /// Valida columnas requeridas y retorna lista de faltantes
  static List<String> validateRequiredColumns(List<String> columns) {
    final normalizedColumns = columns.map((c) => c.toLowerCase().trim()).toSet();
    final missing = <String>[];

    for (final required in RaiConstants.requiredExcelColumns) {
      if (!normalizedColumns.contains(required.toLowerCase())) {
        missing.add(required);
      }
    }

    return missing;
  }

  /// Retorna true si no falta ninguna columna requerida
  static bool hasRequiredColumns(List<String> columns) {
    return validateRequiredColumns(columns).isEmpty;
  }
}
