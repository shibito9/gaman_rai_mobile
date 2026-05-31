import 'package:flutter/foundation.dart';
import '../../data/repositories/history_repository.dart';

/// ViewModel para la pantalla History
class HistoryViewModel extends ChangeNotifier {
  final HistoryRepository _historyRepository = HistoryRepository();
  bool _isLoading = false;
  String? _errorMessage;
  List<Map<String, dynamic>> _history = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Map<String, dynamic>> get history => _history;

  /// Carga el historial de reportes generados
  Future<void> loadHistory() async {
    _setLoading(true);
    _clearError();
    try {
      final history = await _historyRepository.getRaiHistory();
      _history = history;
      debugPrint('HistoryViewModel: Cargados ${history.length} registros del historial');
      _setLoading(false);
    } catch (e) {
      _setError('Error al cargar historial: ${e.toString()}');
      debugPrint('HistoryViewModel: Error al cargar historial - $e');
      _setLoading(false);
    }
  }

  /// TODO: Implementar filtrado por tipo
  /// Filtra el historial por tipo de RAI (daily/monthly)
  Future<void> filterByType(String type) async {
    // TODO: Implementar lógica de filtrado
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// TODO: Implementar filtrado por documento
  /// Filtra el historial por documento de cliente
  Future<void> filterByDocument(String document) async {
    // TODO: Implementar lógica de filtrado
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// TODO: Implementar eliminación de registro
  /// Elimina un registro del historial
  Future<void> deleteRecord(int id) async {
    // TODO: Implementar lógica de eliminación usando HistoryRepository
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      await loadHistory(); // Recargar historial
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// TODO: Implementar limpieza de historial antiguo
  /// Elimina registros antiguos del historial
  Future<void> cleanOldHistory({int daysToKeep = 90}) async {
    // TODO: Implementar lógica usando HistoryRepository.cleanOldHistory()
    _setLoading(true);
    try {
      // TODO: Implementar lógica
      await loadHistory(); // Recargar historial
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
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
