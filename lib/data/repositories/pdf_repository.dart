import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import '../models/rai_record_model.dart';
import '../models/monthly_rai_model.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';

/// Repositorio para generación de documentos PDF
class PdfRepository {
  /// Genera un PDF para un registro RAI diario
  Future<File> generateDailyRaiPdf(RaiRecordModel raiRecord) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Título
              pw.Text(
                'Reporte RAI / ROI',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 24),
              
              // Información principal
              _buildSection('Información del Reporte', [
                _buildRow('ROI N°', raiRecord.roiNumber.toString()),
                _buildRow('Contrato', raiRecord.contrato),
                _buildRow('Cliente', raiRecord.cliente),
                _buildRow('Documento', raiRecord.documento),
                _buildRow('Fecha operación', DateFormatter.formatDate(raiRecord.fechaOperacion)),
                _buildRow('Monto', CurrencyFormatter.formatCurrency(raiRecord.monto)),
              ]),
              
              pw.SizedBox(height: 16),
              
              // Información de ubicación
              _buildSection('Información de Ubicación', [
                _buildRow('Ciudad', raiRecord.ciudad),
                _buildRow('Joyería', raiRecord.joyeria),
              ]),
              
              pw.SizedBox(height: 16),
              
              // Descripciones
              _buildSection('Descripciones', [
                _buildRow('Descripción operación', raiRecord.descripcionOperacion),
                _buildRow('Descripción joyas', raiRecord.descripcionJoyas),
              ]),
              
              pw.SizedBox(height: 16),
              
              // Confirmaciones
              _buildSection('Confirmaciones', [
                _buildRow('Cliente frecuente', raiRecord.clienteFrecuente),
                _buildRow('Operaciones vigentes', raiRecord.operacionesVigentes),
              ]),
              
              pw.SizedBox(height: 16),
              
              // Observaciones
              if (raiRecord.observaciones != null && raiRecord.observaciones!.isNotEmpty) ...[
                _buildSection('Observaciones', [
                  pw.Text(
                    raiRecord.observaciones!,
                    style: pw.TextStyle(fontSize: 12),
                  ),
                ]),
                pw.SizedBox(height: 16),
              ],
              
              // Fecha reporte
              pw.Text(
                'Fecha de reporte: ${DateFormatter.formatDate(raiRecord.fechaReporte)}',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontStyle: pw.FontStyle.italic,
                ),
              ),
            ],
          );
        },
      ),
    );

    // Guardar PDF en directorio local de la app
    final directory = await getApplicationDocumentsDirectory();
    final fileName = 'RAI_${raiRecord.roiNumber}_${raiRecord.contrato}.pdf';
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  /// Genera un PDF para un registro RAI mensual
  Future<String> generateMonthlyRaiPdf(MonthlyRaiModel monthlyRai) async {
    // TODO: Implementar lógica de generación usando package pdf
    throw UnimplementedError();
  }

  /// Vista previa de PDF
  Future<void> previewPdf(String pdfPath) async {
    // TODO: Implementar lógica de vista previa usando package printing
    throw UnimplementedError();
  }

  /// Comparte el PDF generado
  Future<void> sharePdf(String pdfPath) async {
    // TODO: Implementar lógica de compartir usando share_plus
    throw UnimplementedError();
  }

  /// Abre el diálogo de impresión del sistema
  Future<void> printPdf(String pdfPath) async {
    // TODO: Implementar lógica de impresión usando package printing
    throw UnimplementedError();
  }

  /// Construye una sección con título
  pw.Widget _buildSection(String title, List<pw.Widget> children) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 8),
        ...children,
      ],
    );
  }

  /// Construye una fila de datos
  pw.Widget _buildRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 150,
            child: pw.Text(
              '$label:',
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value,
              style: pw.TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
