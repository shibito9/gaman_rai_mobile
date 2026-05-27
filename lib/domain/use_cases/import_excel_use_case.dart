import '../../data/repositories/excel_repository.dart';
import '../../data/models/contract_model.dart';

/// Caso de uso para importar archivos Excel
class ImportExcelUseCase {
  final ExcelRepository _excelRepository;

  ImportExcelUseCase(this._excelRepository);

  /// TODO: Implementar lógica para seleccionar y leer archivo Excel
  /// Selecciona un archivo Excel y retorna la lista de contratos
  Future<List<ContractModel>> execute() async {
    // TODO: Implementar flujo completo:
    // 1. Seleccionar archivo usando ExcelRepository.selectExcelFile()
    // 2. Validar columnas usando ExcelRepository.validateColumns()
    // 3. Leer contratos usando ExcelRepository.readExcelFile()
    // 4. Retornar lista de contratos
    throw UnimplementedError();
  }

  /// TODO: Implementar validación de columnas
  /// Valida que el archivo tenga las columnas requeridas
  Future<bool> validateColumns(String filePath) async {
    // TODO: Implementar lógica de validación
    return await _excelRepository.validateColumns(filePath);
  }
}
