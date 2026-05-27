import '../../data/repositories/excel_repository.dart';

/// Caso de uso para validar columnas de Excel
class ValidateExcelColumnsUseCase {
  final ExcelRepository _excelRepository;

  ValidateExcelColumnsUseCase(this._excelRepository);

  /// TODO: Implementar validación completa de columnas
  /// Valida que el archivo Excel tenga todas las columnas requeridas
  Future<ValidationResult> execute(String filePath) async {
    // TODO: Implementar flujo completo:
    // 1. Obtener nombres de columnas del archivo
    // 2. Validar contra RaiConstants.requiredColumns
    // 3. Usar Validators.validateRequiredColumns()
    // 4. Retornar resultado con columnas faltantes si aplica
    throw UnimplementedError();
  }
}

/// Resultado de validación de columnas
class ValidationResult {
  final bool isValid;
  final List<String> missingColumns;
  final String? errorMessage;

  ValidationResult({
    required this.isValid,
    this.missingColumns = const [],
    this.errorMessage,
  });
}
