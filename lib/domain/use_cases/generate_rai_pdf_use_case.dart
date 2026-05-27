import '../../data/models/rai_record_model.dart';
import '../../data/models/monthly_rai_model.dart';
import '../../data/repositories/pdf_repository.dart';

/// Caso de uso para generar PDF de RAI
class GenerateRaiPdfUseCase {
  final PdfRepository _pdfRepository;

  GenerateRaiPdfUseCase(this._pdfRepository);

  /// TODO: Implementar generación de PDF para RAI diario
  /// Genera un PDF para un registro RAI diario
  Future<String> executeDaily(RaiRecordModel raiRecord) async {
    // TODO: Implementar flujo completo:
    // 1. Usar PdfRepository.generateDailyRaiPdf()
    // 2. Retornar ruta del PDF generado
    throw UnimplementedError();
  }

  /// TODO: Implementar generación de PDF para RAI mensual
  /// Genera un PDF para un registro RAI mensual
  Future<String> executeMonthly(MonthlyRaiModel monthlyRai) async {
    // TODO: Implementar flujo completo:
    // 1. Usar PdfRepository.generateMonthlyRaiPdf()
    // 2. Retornar ruta del PDF generado
    throw UnimplementedError();
  }

  /// TODO: Implementar vista previa de PDF
  /// Abre una vista previa del PDF generado
  Future<void> previewPdf(String pdfPath) async {
    // TODO: Implementar lógica usando PdfRepository.previewPdf()
    throw UnimplementedError();
  }

  /// TODO: Implementar compartir PDF
  /// Comparte el PDF generado
  Future<void> sharePdf(String pdfPath) async {
    // TODO: Implementar lógica usando PdfRepository.sharePdf()
    throw UnimplementedError();
  }

  /// TODO: Implementar impresión de PDF
  /// Abre el diálogo de impresión del sistema
  Future<void> printPdf(String pdfPath) async {
    // TODO: Implementar lógica usando PdfRepository.printPdf()
    throw UnimplementedError();
  }
}
