import 'package:flutter/foundation.dart';
import '../../data/models/rai_record_model.dart';
import '../../data/models/monthly_rai_model.dart';

/// ViewModel para la pantalla PreviewRai
class PreviewRaiViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  RaiRecordModel? _dailyRaiRecord;
  MonthlyRaiModel? _monthlyRaiRecord;
  String? _generatedPdfPath;
  String? _clienteFrecuente;
  String? _operacionesVigentes;
  String? _observaciones;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  RaiRecordModel? get dailyRaiRecord => _dailyRaiRecord;
  MonthlyRaiModel? get monthlyRaiRecord => _monthlyRaiRecord;
  String? get generatedPdfPath => _generatedPdfPath;
  String? get clienteFrecuente => _clienteFrecuente;
  String? get operacionesVigentes => _operacionesVigentes;
  String? get observaciones => _observaciones;

  bool get isDaily => _dailyRaiRecord != null;
  bool get isMonthly => _monthlyRaiRecord != null;

  /// Carga un registro RAI diario para vista previa
  void loadDailyRai(RaiRecordModel raiRecord) {
    _dailyRaiRecord = raiRecord;
    _monthlyRaiRecord = null;
    _clienteFrecuente = raiRecord.clienteFrecuente;
    _operacionesVigentes = raiRecord.operacionesVigentes;
    _observaciones = raiRecord.observaciones;
    notifyListeners();
  }

  /// Carga un registro RAI mensual para vista previa
  void loadMonthlyRai(MonthlyRaiModel monthlyRai) {
    _monthlyRaiRecord = monthlyRai;
    _dailyRaiRecord = null;
    _clienteFrecuente = monthlyRai.clienteFrecuente;
    _operacionesVigentes = monthlyRai.operacionesVigentes;
    _observaciones = monthlyRai.observaciones;
    notifyListeners();
  }

  /// Actualiza cliente frecuente
  void setClienteFrecuente(String value) {
    _clienteFrecuente = value;
    notifyListeners();
  }

  /// Actualiza operaciones vigentes
  void setOperacionesVigentes(String value) {
    _operacionesVigentes = value;
    notifyListeners();
  }

  /// Actualiza observaciones
  void setObservaciones(String value) {
    _observaciones = value;
    notifyListeners();
  }

  /// Confirma los datos (validación básica)
  String? validateAndConfirm() {
    if (_clienteFrecuente == null || _clienteFrecuente!.isEmpty) {
      return 'Debe seleccionar si el cliente es Nuevo o Frecuente';
    }
    if (_operacionesVigentes == null || _operacionesVigentes!.isEmpty) {
      return 'Debe seleccionar si tiene operaciones vigentes (SI/NO)';
    }
    return null; // Validación exitosa
  }

  /// Genera el PDF del RAI actual
  Future<void> generatePdf() async {
    // TODO: Implementar flujo completo:
    // 1. Usar GenerateRaiPdfUseCase
    // 2. Generar PDF según tipo (daily/monthly)
    // 3. Actualizar ruta del PDF generado
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// Confirma la generación y guarda en historial
  Future<void> confirmGeneration() async {
    // TODO: Implementar flujo completo:
    // 1. Generar PDF si no existe
    // 2. Guardar en historial usando SaveRaiHistoryUseCase
    // 3. Actualizar ruta PDF en el registro
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// Vista previa de PDF
  Future<void> previewPdf() async {
    // TODO: Implementar lógica usando GenerateRaiPdfUseCase.previewPdf()
  }

  /// Comparte el PDF generado
  Future<void> sharePdf() async {
    // TODO: Implementar lógica usando GenerateRaiPdfUseCase.sharePdf()
  }

  /// Abre el diálogo de impresión del sistema
  Future<void> printPdf() async {
    // TODO: Implementar lógica usando GenerateRaiPdfUseCase.printPdf()
  }

  /// Limpia los datos de vista previa
  void clearData() {
    _dailyRaiRecord = null;
    _monthlyRaiRecord = null;
    _generatedPdfPath = null;
    _clienteFrecuente = null;
    _operacionesVigentes = null;
    _observaciones = null;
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

  void clearError() {
    _setError(null);
  }
}
