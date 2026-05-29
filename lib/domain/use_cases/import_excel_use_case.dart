import '../../data/repositories/excel_repository.dart';
import '../../data/models/contract_model.dart';
import '../../core/utils/validators.dart';
import 'package:path/path.dart' as path;

/// Caso de uso para importar archivos Excel
class ImportExcelUseCase {
  final ExcelRepository _excelRepository;

  ImportExcelUseCase(this._excelRepository);

  /// Selecciona un archivo Excel y retorna la lista de contratos
  Future<ImportExcelResult> execute() async {
    // Seleccionar archivo
    final filePath = await _excelRepository.pickExcelFile();
    if (filePath == null) {
      return ImportExcelResult(
        filePath: null,
        contracts: [],
        totalRows: 0,
        errorMessage: 'No se seleccionó ningún archivo',
      );
    }

    // Validar extensión
    if (!Validators.isXlsxFile(filePath)) {
      return ImportExcelResult(
        filePath: filePath,
        contracts: [],
        totalRows: 0,
        errorMessage: 'El archivo debe ser .xlsx',
      );
    }

    try {
      // Leer contratos
      final contracts = await _excelRepository.readContractsFromExcel(filePath);
      
      return ImportExcelResult(
        filePath: filePath,
        contracts: contracts,
        totalRows: contracts.length,
      );
    } catch (e) {
      return ImportExcelResult(
        filePath: filePath,
        contracts: [],
        totalRows: 0,
        errorMessage: e.toString(),
      );
    }
  }
}

/// Resultado de importación de Excel
class ImportExcelResult {
  final String? filePath;
  final List<ContractModel> contracts;
  final int totalRows;
  final String? errorMessage;

  ImportExcelResult({
    this.filePath,
    required this.contracts,
    required this.totalRows,
    this.errorMessage,
  });

  String? get fileName {
    if (filePath == null) return null;
    return path.basename(filePath!);
  }

  bool get hasError => errorMessage != null;
  bool get hasData => contracts.isNotEmpty;
}
