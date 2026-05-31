import 'package:flutter/foundation.dart';
import '../../data/models/contract_model.dart';
import '../../data/models/monthly_rai_model.dart';
import '../../domain/use_cases/import_excel_use_case.dart';
import '../../domain/use_cases/process_monthly_rai_use_case.dart';
import '../../data/repositories/excel_repository.dart';
import '../../data/repositories/history_repository.dart';

/// ViewModel para la pantalla MonthlyRai
class MonthlyRaiViewModel extends ChangeNotifier {
  final ImportExcelUseCase _importExcelUseCase;
  final ProcessMonthlyRaiUseCase _processMonthlyRaiUseCase;

  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedFileName;
  String? _selectedFilePath;
  int _totalRows = 0;
  List<ContractModel> _importedContracts = [];
  List<MonthlyRaiModel> _monthlyCandidates = [];

  MonthlyRaiViewModel()
      : _importExcelUseCase = ImportExcelUseCase(ExcelRepository()),
        _processMonthlyRaiUseCase = ProcessMonthlyRaiUseCase(HistoryRepository());

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedFileName => _selectedFileName;
  String? get selectedFilePath => _selectedFilePath;
  int get totalRows => _totalRows;
  List<ContractModel> get importedContracts => _importedContracts;
  List<MonthlyRaiModel> get monthlyCandidates => _monthlyCandidates;

  int get totalCandidates => _monthlyCandidates.length;
  bool get hasCandidates => _monthlyCandidates.isNotEmpty;
  bool get hasImportedFile => _selectedFilePath != null;
  bool get hasError => _errorMessage != null;

  /// Importa y procesa RAI mensual desde Excel
  Future<void> importAndProcessMonthlyRai() async {
    debugPrint('MonthlyRaiViewModel: Botón RAI mensual presionado');
    
    // Limpiar estado anterior
    _clearState();
    _setLoading(true);
    
    try {
      // Importar Excel
      final result = await _importExcelUseCase.execute();
      
      if (result.hasError) {
        _setError(result.errorMessage);
        _setLoading(false);
        return;
      }
      
      if (!result.hasData) {
        _setError('No se encontraron datos en el archivo');
        _setLoading(false);
        return;
      }
      
      // Guardar datos de importación
      _selectedFileName = result.fileName;
      _selectedFilePath = result.filePath;
      _totalRows = result.totalRows;
      _importedContracts = result.contracts;
      
      debugPrint('MonthlyRaiViewModel: Registros importados: $_totalRows');
      
      // Procesar contratos para detectar candidatos mensuales
      _monthlyCandidates = await _processMonthlyRaiUseCase(_importedContracts);
      
      debugPrint('MonthlyRaiViewModel: Candidatos mensuales generados: ${_monthlyCandidates.length}');
      
      notifyListeners();
    } catch (e) {
      _setError('Error al procesar: ${e.toString()}');
      debugPrint('MonthlyRaiViewModel: Error - $e');
    } finally {
      _setLoading(false);
    }
  }

  void _clearState() {
    _errorMessage = null;
    _selectedFileName = null;
    _selectedFilePath = null;
    _totalRows = 0;
    _importedContracts = [];
    _monthlyCandidates = [];
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }

  void clearError() {
    _setError(null);
  }
}
