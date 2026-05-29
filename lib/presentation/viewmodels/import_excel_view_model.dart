import 'package:flutter/foundation.dart';
import '../../data/models/contract_model.dart';
import '../../domain/use_cases/import_excel_use_case.dart';
import '../../domain/use_cases/validate_excel_columns_use_case.dart';
import '../../data/repositories/excel_repository.dart';

/// ViewModel para la pantalla ImportExcel
class ImportExcelViewModel extends ChangeNotifier {
  final ImportExcelUseCase _importExcelUseCase;
  final ValidateExcelColumnsUseCase _validateExcelColumnsUseCase;

  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedFilePath;
  String? _selectedFileName;
  List<ContractModel> _contracts = [];
  List<String> _missingColumns = [];

  ImportExcelViewModel()
      : _importExcelUseCase = ImportExcelUseCase(ExcelRepository()),
        _validateExcelColumnsUseCase = ValidateExcelColumnsUseCase(ExcelRepository());

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedFilePath => _selectedFilePath;
  String? get selectedFileName => _selectedFileName;
  List<ContractModel> get contracts => _contracts;
  List<String> get missingColumns => _missingColumns;

  int get totalContracts => _contracts.length;
  bool get hasData => _contracts.isNotEmpty;
  bool get hasErrors => _errorMessage != null || _missingColumns.isNotEmpty;

  /// Selecciona y procesa un archivo Excel
  Future<void> pickAndImportExcel() async {
    debugPrint('ImportExcel: Botón presionado, iniciando selección de archivo');
    _clearError();
    _missingColumns.clear();
    _setLoading(true);

    try {
      final result = await _importExcelUseCase.execute();

      if (result.hasError) {
        debugPrint('ImportExcel: Error - ${result.errorMessage}');
        _setError(result.errorMessage);
        _setLoading(false);
        return;
      }

      if (result.filePath != null) {
        debugPrint('ImportExcel: Archivo seleccionado - ${result.fileName}');
        _selectedFilePath = result.filePath;
        _selectedFileName = result.fileName;
        _contracts = result.contracts;
        debugPrint('ImportExcel: Contratos leídos - ${result.totalRows}');

        // Validar columnas si hay archivo
        if (result.filePath != null) {
          final validation = await _validateExcelColumnsUseCase.execute(result.filePath!);
          if (!validation.isValid) {
            debugPrint('ImportExcel: Columnas faltantes - ${validation.missingColumns}');
            _missingColumns = validation.missingColumns;
          }
        }
      }

      _setLoading(false);
    } catch (e) {
      debugPrint('ImportExcel: Error capturado - ${e.toString()}');
      _setError(e.toString());
      _setLoading(false);
    }

    notifyListeners();
  }

  /// Limpia la selección actual
  void clearSelection() {
    _selectedFilePath = null;
    _selectedFileName = null;
    _contracts = [];
    _missingColumns.clear();
    _clearError();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
