import 'package:flutter/foundation.dart';
import '../../data/models/contract_model.dart';
import '../../data/models/rai_record_model.dart';
import '../../domain/use_cases/import_excel_use_case.dart';
import '../../domain/use_cases/process_daily_rai_use_case.dart';
import '../../data/repositories/excel_repository.dart';
import '../../data/repositories/history_repository.dart';

/// ViewModel para la pantalla DailyRai
class DailyRaiViewModel extends ChangeNotifier {
  final ImportExcelUseCase _importExcelUseCase;
  final ProcessDailyRaiUseCase _processDailyRaiUseCase;

  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedFileName;
  String? _selectedFilePath;
  int _totalRows = 0;
  List<ContractModel> _importedContracts = [];
  List<RaiRecordModel> _dailyCandidates = [];

  DailyRaiViewModel()
      : _importExcelUseCase = ImportExcelUseCase(ExcelRepository()),
        _processDailyRaiUseCase = ProcessDailyRaiUseCase(HistoryRepository());

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedFileName => _selectedFileName;
  String? get selectedFilePath => _selectedFilePath;
  int get totalRows => _totalRows;
  List<ContractModel> get importedContracts => _importedContracts;
  List<RaiRecordModel> get dailyCandidates => _dailyCandidates;
  List<RaiRecordModel> get raiRecords => _dailyCandidates;

  int get totalCandidates => _dailyCandidates.length;
  bool get hasCandidates => _dailyCandidates.isNotEmpty;
  bool get hasImportedFile => _selectedFileName != null;
  bool get hasError => _errorMessage != null;

  /// Importa y procesa archivo Excel para generar candidatos RAI diarios
  Future<void> importAndProcessDailyRai() async {
    debugPrint('DailyRai: Botón presionado, iniciando importación y procesamiento');
    _clearError();
    _clearData();
    _setLoading(true);

    try {
      // 1. Importar Excel
      final result = await _importExcelUseCase.execute();

      if (result.hasError) {
        debugPrint('DailyRai: Error al importar - ${result.errorMessage}');
        _setError(result.errorMessage);
        _setLoading(false);
        return;
      }

      if (result.filePath == null) {
        debugPrint('DailyRai: No se seleccionó ningún archivo');
        _setError('No se seleccionó ningún archivo');
        _setLoading(false);
        return;
      }

      debugPrint('DailyRai: Registros importados - ${result.totalRows}');
      _selectedFilePath = result.filePath;
      _selectedFileName = result.fileName;
      _totalRows = result.totalRows;
      _importedContracts = result.contracts;

      // 2. Procesar contratos para RAI diario
      final candidates = await _processDailyRaiUseCase.call(_importedContracts);
      _dailyCandidates = candidates;
      debugPrint('DailyRai: Candidatos diarios generados - ${candidates.length}');

      _setLoading(false);
    } catch (e) {
      debugPrint('DailyRai: Error capturado - ${e.toString()}');
      _setError(e.toString());
      _setLoading(false);
    }

    notifyListeners();
  }

  /// TODO: Implementar confirmación de cliente frecuente
  /// Confirma si el cliente es Nuevo o Frecuente
  void setClientFrequent(String contractId, bool isFrequent) {
    // TODO: Implementar lógica de actualización
    notifyListeners();
  }

  /// TODO: Implementar confirmación de operaciones vigentes
  /// Confirma si tiene operaciones vigentes (SI/NO)
  void setOperationsVigentes(String contractId, bool hasOperations) {
    // TODO: Implementar lógica de actualización
    notifyListeners();
  }

  /// TODO: Implementar actualización de número ROI
  /// Actualiza el número ROI actual
  void updateRoiNumber(int roiNumber) {
    // TODO: Implementar lógica
    notifyListeners();
  }

  void clearData() {
    _selectedFileName = null;
    _selectedFilePath = null;
    _totalRows = 0;
    _importedContracts = [];
    _dailyCandidates = [];
    notifyListeners();
  }

  void _clearData() {
    clearData();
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
