import '../../data/models/contract_model.dart';
import '../../data/database/database_helper.dart';

/// Caso de uso para verificar duplicados
class CheckDuplicatesUseCase {
  final DatabaseHelper _databaseHelper;

  CheckDuplicatesUseCase(this._databaseHelper);

  /// TODO: Implementar verificación de contratos duplicados
  /// Verifica qué contratos ya fueron procesados individualmente
  Future<List<String>> checkContractDuplicates(
    List<ContractModel> contracts,
  ) async {
    // TODO: Implementar flujo completo:
    // 1. Para cada contrato, verificar usando DatabaseHelper.isContractProcessed()
    // 2. Retornar lista de contratos duplicados
    throw UnimplementedError();
  }

  /// TODO: Implementar verificación de periodos mensuales duplicados
  /// Verifica qué combinaciones documento-periodo ya fueron procesadas
  Future<Map<String, bool>> checkMonthlyDuplicates(
    Map<String, List<ContractModel>> groupedContracts,
  ) async {
    // TODO: Implementar flujo completo:
    // 1. Para cada grupo (documento-periodo), verificar usando DatabaseHelper.isMonthlyProcessed()
    // 2. Retornar mapa con clave y estado de duplicado
    throw UnimplementedError();
  }

  /// TODO: Implementar filtrado de contratos no duplicados
  /// Filtra contratos que no han sido procesados
  Future<List<ContractModel>> filterNonDuplicateContracts(
    List<ContractModel> contracts,
  ) async {
    // TODO: Implementar lógica de filtrado
    throw UnimplementedError();
  }

  /// TODO: Implementar filtrado de grupos mensuales no duplicados
  /// Filtra grupos mensuales que no han sido procesados
  Future<Map<String, List<ContractModel>>> filterNonDuplicateMonthly(
    Map<String, List<ContractModel>> groupedContracts,
  ) async {
    // TODO: Implementar lógica de filtrado
    throw UnimplementedError();
  }
}
