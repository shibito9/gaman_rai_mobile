import '../../data/models/rai_record_model.dart';
import '../../data/models/monthly_rai_model.dart';
import '../../data/repositories/rai_repository.dart';
import '../../data/database/database_helper.dart';

/// Caso de uso para guardar historial de RAI
class SaveRaiHistoryUseCase {
  final RaiRepository _raiRepository;
  final DatabaseHelper _databaseHelper;

  SaveRaiHistoryUseCase(this._raiRepository, this._databaseHelper);

  /// TODO: Implementar guardado de RAI diario en historial
  /// Guarda un registro RAI diario en el historial
  Future<void> executeDaily(RaiRecordModel raiRecord) async {
    // TODO: Implementar flujo completo:
    // 1. Usar RaiRepository.saveDailyRai()
    // 2. Insertar en tabla rai_history usando DatabaseHelper
    throw UnimplementedError();
  }

  /// TODO: Implementar guardado de RAI mensual en historial
  /// Guarda un registro RAI mensual en el historial
  Future<void> executeMonthly(MonthlyRaiModel monthlyRai) async {
    // TODO: Implementar flujo completo:
    // 1. Usar RaiRepository.saveMonthlyRai()
    // 2. Insertar en tabla rai_history usando DatabaseHelper
    throw UnimplementedError();
  }

  /// TODO: Implementar actualización de ruta PDF
  /// Actualiza la ruta del PDF en el historial
  Future<void> updatePdfPath(String type, String id, String pdfPath) async {
    // TODO: Implementar lógica usando RaiRepository.updatePdfPath()
    throw UnimplementedError();
  }
}
