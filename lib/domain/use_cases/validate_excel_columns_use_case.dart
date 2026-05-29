import '../../data/repositories/excel_repository.dart';
import '../../core/utils/validators.dart';

/// Caso de uso para validar columnas de Excel
class ValidateExcelColumnsUseCase {
  final ExcelRepository _excelRepository;

  ValidateExcelColumnsUseCase(this._excelRepository);

  /// Valida que el archivo Excel tenga todas las columnas requeridas
  Future<ValidationResult> execute(String filePath) async {
    try {
      // Obtener columnas normalizadas del archivo
      final columns = await _excelRepository.getNormalizedColumns(filePath);
      
      // Validar columnas requeridas
      final missingColumns = Validators.validateRequiredColumns(columns);
      
      if (missingColumns.isEmpty) {
        return ValidationResult(isValid: true);
      } else {
        return ValidationResult(
          isValid: false,
          missingColumns: missingColumns,
          errorMessage: 'Faltan columnas obligatorias: ${missingColumns.join(', ')}',
        );
      }
    } catch (e) {
      return ValidationResult(
        isValid: false,
        errorMessage: 'Error al validar columnas: ${e.toString()}',
      );
    }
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
