import 'package:flutter/foundation.dart';
import '../../data/models/contract_model.dart';
import '../../data/models/rai_record_model.dart';
import '../../data/repositories/history_repository.dart';
import '../../core/constants/rai_constants.dart';
import '../../core/utils/currency_formatter.dart';

/// Caso de uso para procesar RAI diario
class ProcessDailyRaiUseCase {
  final HistoryRepository _historyRepository;

  ProcessDailyRaiUseCase(this._historyRepository);

  /// Procesa contratos para generar reportes RAI diarios candidatos
  Future<List<RaiRecordModel>> call(List<ContractModel> contracts) async {
    debugPrint('ProcessDailyRai: Iniciando procesamiento de ${contracts.length} contratos');
    
    // 1. Agrupar contratos por número de contrato
    final groupedContracts = <String, List<ContractModel>>{};
    for (final contract in contracts) {
      if (contract.contrato.isNotEmpty) {
        groupedContracts.putIfAbsent(contract.contrato, () => []).add(contract);
      }
    }
    debugPrint('ProcessDailyRai: Contratos agrupados en ${groupedContracts.length} grupos únicos');

    // 2. Obtener configuración y último ROI
    final settings = await _historyRepository.getSettings();
    final threshold = settings.threshold;
    final lastRoiNumber = await _historyRepository.getLastRoiNumber();
    debugPrint('ProcessDailyRai: Threshold: $threshold, Último ROI: $lastRoiNumber');

    // 3. Procesar cada grupo de contratos
    final candidates = <RaiRecordModel>[];
    int currentRoiNumber = lastRoiNumber;
    int omittedByThreshold = 0;
    int omittedByDuplicate = 0;

    for (final entry in groupedContracts.entries) {
      final contractNumber = entry.key;
      final contractGroup = entry.value;

      // Seleccionar fila base (la más reciente por fechaOperacion)
      final baseContract = _selectBaseContract(contractGroup);

      // Filtrar por monto
      if (baseContract.monto < threshold) {
        omittedByThreshold++;
        continue;
      }

      // Verificar duplicados
      final isProcessed = await _historyRepository.isContractProcessed(contractNumber);
      if (isProcessed) {
        omittedByDuplicate++;
        continue;
      }

      // Construir descripción de joyas
      final descripcionJoyas = _buildJewelryDescription(contractGroup);

      // Incrementar ROI
      currentRoiNumber++;

      // Crear RaiRecordModel
      final raiRecord = RaiRecordModel(
        roiNumber: currentRoiNumber,
        contrato: contractNumber,
        cliente: baseContract.nombre,
        documento: baseContract.documento,
        fechaOperacion: baseContract.fechaOperacion,
        monto: baseContract.monto,
        joyeria: baseContract.joyeria.isNotEmpty ? baseContract.joyeria : 'SIN JOYERÍA',
        ciudad: baseContract.ciudad.isNotEmpty ? baseContract.ciudad : 'SIN CIUDAD',
        descripcionOperacion: RaiConstants.defaultDailyDescription,
        descripcionJoyas: descripcionJoyas,
        clienteFrecuente: 'Pendiente de confirmar',
        operacionesVigentes: 'Pendiente de confirmar',
        observaciones: 'Se genera reporte por monto, debido a que el contrato N° $contractNumber fue realizado por valor de ${CurrencyFormatter.formatCurrency(baseContract.monto)}, superando el monto establecido para reporte.',
        fechaReporte: DateTime.now(),
        pdfPath: '',
      );

      candidates.add(raiRecord);
    }

    debugPrint('ProcessDailyRai: Candidatos generados: ${candidates.length}');
    debugPrint('ProcessDailyRai: Omitidos por threshold: $omittedByThreshold');
    debugPrint('ProcessDailyRai: Omitidos por duplicado: $omittedByDuplicate');

    return candidates;
  }

  /// Selecciona la fila base del contrato (la más reciente por fechaOperacion)
  ContractModel _selectBaseContract(List<ContractModel> group) {
    // Ordenar por fechaOperacion descendente, tomar la primera
    final sorted = List<ContractModel>.from(group)
      ..sort((a, b) {
        if (a.fechaOperacion == null && b.fechaOperacion == null) return 0;
        if (a.fechaOperacion == null) return 1;
        if (b.fechaOperacion == null) return -1;
        return b.fechaOperacion!.compareTo(a.fechaOperacion!);
      });
    return sorted.first;
  }

  /// Construye descripción de joyas agrupando familias
  String _buildJewelryDescription(List<ContractModel> group) {
    final familyCount = <String, int>{};

    for (final contract in group) {
      final familia = contract.familia.isEmpty ? 'SIN DESCRIPCION' : contract.familia;
      familyCount[familia] = (familyCount[familia] ?? 0) + 1;
    }

    if (familyCount.isEmpty) {
      return 'SIN DESCRIPCION';
    }

    final parts = <String>[];
    for (final entry in familyCount.entries) {
      parts.add('${entry.value} x ${entry.key}');
    }

    return parts.join(', ');
  }
}
