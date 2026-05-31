import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/models/rai_record_model.dart';
import '../../data/models/monthly_rai_model.dart';
import '../../data/models/processed_contract_model.dart';
import '../../data/repositories/pdf_repository.dart';
import '../../data/repositories/history_repository.dart';

/// ViewModel para la pantalla PreviewRai
class PreviewRaiViewModel extends ChangeNotifier {
  final PdfRepository _pdfRepository = PdfRepository();
  final HistoryRepository _historyRepository = HistoryRepository();

  bool _isLoading = false;
  bool _isGeneratingPdf = false;
  String? _errorMessage;
  RaiRecordModel? _dailyRaiRecord;
  MonthlyRaiModel? _monthlyRaiRecord;
  String? _generatedPdfPath;
  String? _clienteFrecuente;
  String? _operacionesVigentes;
  String? _observaciones;

  bool get isLoading => _isLoading;
  bool get isGeneratingPdf => _isGeneratingPdf;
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

  /// Confirma y genera PDF para RAI diario
  Future<String?> confirmAndGenerateDailyPdf() async {
    // Validar datos manuales
    final validationError = validateAndConfirm();
    if (validationError != null) {
      _setError(validationError);
      return null;
    }

    if (_dailyRaiRecord == null) {
      _setError('No hay registro RAI diario para generar PDF');
      return null;
    }

    // Verificar si el contrato ya fue procesado
    final isProcessed = await _historyRepository.isContractProcessed(_dailyRaiRecord!.contrato);
    if (isProcessed) {
      _setError('Este contrato ya fue procesado.');
      return null;
    }

    _setGeneratingPdf(true);
    _clearError();

    try {
      // Crear copia del RaiRecordModel con datos confirmados
      final updatedRecord = _dailyRaiRecord!.copyWith(
        clienteFrecuente: _clienteFrecuente,
        operacionesVigentes: _operacionesVigentes,
        observaciones: _observaciones,
      );

      // Generar PDF
      final pdfFile = await _pdfRepository.generateDailyRaiPdf(updatedRecord);
      _generatedPdfPath = pdfFile.path;

      debugPrint('PreviewRaiViewModel: PDF generado en ${pdfFile.path}');

      // Actualizar el registro con la ruta del PDF
      final recordWithPdf = updatedRecord.copyWith(pdfPath: pdfFile.path);

      // Guardar en historial
      await _historyRepository.insertDailyRaiHistory(recordWithPdf);
      debugPrint('PreviewRaiViewModel: Guardado en historial');

      // Guardar contrato como procesado
      final processedContract = ProcessedContractModel(
        contrato: _dailyRaiRecord!.contrato,
        roiNumber: _dailyRaiRecord!.roiNumber,
        documento: _dailyRaiRecord!.documento,
        cliente: _dailyRaiRecord!.cliente,
        monto: _dailyRaiRecord!.monto,
        fechaOperacion: _dailyRaiRecord!.fechaOperacion,
        fechaReporte: _dailyRaiRecord!.fechaReporte,
        createdAt: DateTime.now(),
      );
      await _historyRepository.saveProcessedContract(processedContract);
      debugPrint('PreviewRaiViewModel: Contrato marcado como procesado');

      // Actualizar último ROI
      await _historyRepository.updateLastRoiNumber(_dailyRaiRecord!.roiNumber);
      debugPrint('PreviewRaiViewModel: Último ROI actualizado a ${_dailyRaiRecord!.roiNumber}');

      _setGeneratingPdf(false);
      return pdfFile.path;
    } catch (e) {
      _setError('Error al generar PDF: ${e.toString()}');
      debugPrint('PreviewRaiViewModel: Error al generar PDF - $e');
      _setGeneratingPdf(false);
      return null;
    }
  }

  /// Abre la vista previa del PDF generado
  Future<void> previewPdf() async {
    if (_generatedPdfPath == null || _generatedPdfPath!.isEmpty) {
      _setError('No hay PDF generado para vista previa');
      return;
    }

    final file = File(_generatedPdfPath!);
    if (!file.existsSync()) {
      _setError('El archivo PDF no existe: ${_generatedPdfPath}');
      return;
    }

    try {
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async {
          final bytes = await file.readAsBytes();
          return bytes;
        },
        name: file.path.split('/').last,
      );
    } catch (e) {
      _setError('Error al abrir vista previa: ${e.toString()}');
      debugPrint('PreviewRaiViewModel: Error al abrir vista previa - $e');
    }
  }

  /// Comparte el PDF generado
  Future<void> sharePdf() async {
    if (_generatedPdfPath == null || _generatedPdfPath!.isEmpty) {
      _setError('No hay PDF generado para compartir');
      return;
    }

    final file = File(_generatedPdfPath!);
    if (!file.existsSync()) {
      _setError('El archivo PDF no existe: ${_generatedPdfPath}');
      return;
    }

    try {
      await Share.shareXFiles(
        [XFile(_generatedPdfPath!)],
        subject: 'Reporte RAI',
        text: 'Adjunto reporte RAI generado',
      );
    } catch (e) {
      _setError('Error al compartir PDF: ${e.toString()}');
      debugPrint('PreviewRaiViewModel: Error al compartir PDF - $e');
    }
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

  void _setGeneratingPdf(bool value) {
    _isGeneratingPdf = value;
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
