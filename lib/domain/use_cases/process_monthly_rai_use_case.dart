import 'package:flutter/foundation.dart';
import '../../data/models/contract_model.dart';
import '../../data/models/monthly_rai_model.dart';
import '../../data/repositories/history_repository.dart';
import '../../core/constants/rai_constants.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/text_normalizer.dart';

/// Caso de uso para procesar RAI continuo/mensual
class ProcessMonthlyRaiUseCase {
  final HistoryRepository _historyRepository;

  ProcessMonthlyRaiUseCase(this._historyRepository);

  /// Procesa contratos para generar reportes RAI mensuales candidatos
  Future<List<MonthlyRaiModel>> call(List<ContractModel> contracts) async {
    debugPrint('ProcessMonthlyRai: Iniciando procesamiento de ${contracts.length} contratos');
    
    final candidates = <MonthlyRaiModel>[];
    
    // 1. Agrupar contratos por documento + periodo
    final groupedContracts = <String, List<ContractModel>>{};
    for (final contract in contracts) {
      // Determinar periodo
      String periodo = contract.periodo;
      if (periodo.isEmpty && contract.fechaOperacion != null) {
        periodo = DateFormatter.getPeriod(contract.fechaOperacion);
      }
      
      if (periodo.isEmpty) continue;
      
      // Normalizar documento
      final normalizedDoc = TextNormalizer.normalizeDocument(contract.documento);
      final key = '${normalizedDoc}_$periodo';
      
      groupedContracts.putIfAbsent(key, () => []).add(contract);
    }
    
    debugPrint('ProcessMonthlyRai: Agrupados en ${groupedContracts.length} grupos documento-periodo');
    
    // 2. Obtener último ROI
    final lastRoi = await _historyRepository.getLastRoiNumber();
    var currentRoi = lastRoi;
    
    // 3. Procesar cada grupo
    int omittedByDuplicate = 0;
    int omittedByContractCount = 0;
    int omittedByThreshold = 0;
    
    for (final entry in groupedContracts.entries) {
      final documentPeriodKey = entry.key;
      final groupContracts = entry.value;
      
      // Verificar duplicados
      final isProcessed = await _historyRepository.isMonthlyProcessed(documentPeriodKey);
      if (isProcessed) {
        omittedByDuplicate++;
        debugPrint('ProcessMonthlyRai: Omitiendo grupo $documentPeriodKey (ya procesado)');
        continue;
      }
      
      // Obtener contratos únicos por número de contrato
      final uniqueContracts = <String>{};
      final uniqueContractMap = <String, ContractModel>{};
      for (final contract in groupContracts) {
        if (contract.contrato.isNotEmpty && !uniqueContracts.contains(contract.contrato)) {
          uniqueContracts.add(contract.contrato);
          uniqueContractMap[contract.contrato] = contract;
        }
      }
      
      // Verificar mínimo 2 contratos únicos
      if (uniqueContracts.length < 2) {
        omittedByContractCount++;
        continue;
      }
      
      // Sumar montos únicos por contrato
      double totalMonto = 0;
      for (final contrato in uniqueContracts) {
        totalMonto += uniqueContractMap[contrato]!.monto;
      }
      
      // Verificar threshold
      if (totalMonto < RaiConstants.defaultThreshold) {
        omittedByThreshold++;
        continue;
      }
      
      // Asignar ROI temporal
      currentRoi++;
      
      // Construir datos del candidato
      final firstContract = groupContracts.first;
      final cliente = firstContract.nombre.isNotEmpty ? firstContract.nombre : 'Cliente';
      final documento = firstContract.documento;
      final periodo = documentPeriodKey.split('_').last;
      
      // Obtener fechas únicas
      final fechasUnicas = <DateTime>{};
      for (final contract in groupContracts) {
        if (contract.fechaOperacion != null) {
          fechasUnicas.add(contract.fechaOperacion!);
        }
      }
      final fechasOrdenadas = fechasUnicas.toList()..sort();
      final fechasTexto = fechasOrdenadas
          .map((f) => DateFormatter.formatDate(f))
          .join(' - ');
      
      // Obtener familias y descripción de joyas
      final familias = <String>{};
      final familiaCount = <String, int>{};
      for (final contract in groupContracts) {
        if (contract.familia.isNotEmpty) {
          familias.add(contract.familia);
          familiaCount[contract.familia] = (familiaCount[contract.familia] ?? 0) + 1;
        }
      }
      
      // Construir descripción de joyas
      final descripcionJoyas = familiaCount.entries
          .map((e) => '${e.value} x ${e.key}')
          .join(', ');
      
      // Compactar contratos
      final contratosList = uniqueContracts.toList()..sort();
      final contratosTexto = TextNormalizer.compactContracts(contratosList);
      
      // Construir observaciones
      final observaciones = 'Se genera reporte por operaciones continuas, debido a que el cliente realizó varios contratos durante $periodo por valor total de ${CurrencyFormatter.formatCurrency(totalMonto)}, superando el monto establecido para reporte. Contratos: $contratosTexto.';
      
      // Crear MonthlyRaiModel
      final candidate = MonthlyRaiModel(
        roiNumber: currentRoi,
        documento: documento,
        cliente: cliente,
        periodo: periodo,
        contratos: contratosList,
        contratosTexto: contratosTexto,
        fechasTexto: fechasTexto,
        montoTotal: totalMonto,
        joyeria: firstContract.joyeria.isNotEmpty ? firstContract.joyeria : RaiConstants.defaultBranch,
        ciudad: firstContract.ciudad.isNotEmpty ? firstContract.ciudad : RaiConstants.defaultCity,
        descripcionJoyas: descripcionJoyas,
        familias: familias.toList(),
        clienteFrecuente: 'Frecuente',
        operacionesVigentes: 'Pendiente de confirmar',
        observaciones: observaciones,
        fechaReporte: DateTime.now(),
        pdfPath: '',
      );
      
      candidates.add(candidate);
    }
    
    debugPrint('ProcessMonthlyRai: Candidatos generados: ${candidates.length}');
    debugPrint('ProcessMonthlyRai: Omitidos por duplicado: $omittedByDuplicate');
    debugPrint('ProcessMonthlyRai: Omitidos por contratos insuficientes: $omittedByContractCount');
    debugPrint('ProcessMonthlyRai: Omitidos por monto insuficiente: $omittedByThreshold');
    
    return candidates;
  }
}
