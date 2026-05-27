import 'package:flutter/foundation.dart';
import '../../data/models/app_settings_model.dart';

/// ViewModel para la pantalla Settings
class SettingsViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  AppSettingsModel? _settings;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  AppSettingsModel? get settings => _settings;

  // Form fields
  String _analystName = '';
  String _branch = '';
  String _city = '';
  String _companyName = '';
  double _threshold = 7000000;
  int _lastRoiNumber = 0;

  String get analystName => _analystName;
  String get branch => _branch;
  String get city => _city;
  String get companyName => _companyName;
  double get threshold => _threshold;
  int get lastRoiNumber => _lastRoiNumber;

  /// TODO: Implementar carga de configuración
  /// Carga la configuración desde la base de datos
  Future<void> loadSettings() async {
    // TODO: Implementar flujo completo:
    // 1. Usar DatabaseHelper.getAppSettings()
    // 2. Actualizar estado con resultados
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// TODO: Implementar guardado de configuración
  /// Guarda la configuración en la base de datos
  Future<void> saveSettings() async {
    // TODO: Implementar flujo completo:
    // 1. Crear AppSettingsModel con valores actuales
    // 2. Usar DatabaseHelper.saveAppSettings()
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// TODO: Implementar actualización de último ROI
  /// Actualiza el número del último ROI usado
  Future<void> updateLastRoiNumber(int roiNumber) async {
    // TODO: Implementar lógica usando DatabaseHelper.updateLastRoiNumber()
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// Actualiza el nombre del analista
  void updateAnalystName(String value) {
    _analystName = value;
    notifyListeners();
  }

  /// Actualiza la sucursal
  void updateBranch(String value) {
    _branch = value;
    notifyListeners();
  }

  /// Actualiza la ciudad
  void updateCity(String value) {
    _city = value;
    notifyListeners();
  }

  /// Actualiza el nombre de la empresa
  void updateCompanyName(String value) {
    _companyName = value;
    notifyListeners();
  }

  /// Actualiza el umbral mínimo
  void updateThreshold(double value) {
    _threshold = value;
    notifyListeners();
  }

  /// Actualiza el último ROI usado
  void updateLastRoiNumberField(int value) {
    _lastRoiNumber = value;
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
