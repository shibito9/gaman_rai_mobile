import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:excel/excel.dart';
import '../models/contract_model.dart';
import '../../core/utils/text_normalizer.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/constants/rai_constants.dart';

/// Repositorio para operaciones relacionadas con archivos Excel
class ExcelRepository {
  /// Selecciona un archivo Excel usando file_picker
  Future<String?> pickExcelFile() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );
    
    if (result != null && result.files.isNotEmpty && result.files.first.path != null) {
      return result.files.first.path;
    }
    return null;
  }

  /// Obtiene columnas normalizadas del archivo Excel
  Future<List<String>> getNormalizedColumns(String filePath) async {
    final bytes = await File(filePath).readAsBytes();
    final excel = Excel.decodeBytes(bytes);
    
    // Tomar primera hoja
    final sheet = excel.tables.values.first;
    if (sheet.rows.isEmpty) {
      return [];
    }
    
    // Leer primera fila como encabezados
    final headerRow = sheet.rows.first;
    final normalizedColumns = <String>[];
    
    for (final cell in headerRow) {
      final rawValue = _getCellValue(cell);
      final normalized = TextNormalizer.normalizeKey(rawValue);
      
      // Aplicar alias si existe
      final aliased = RaiConstants.columnAliases[normalized] ?? normalized;
      normalizedColumns.add(aliased);
    }
    
    return normalizedColumns;
  }

  /// Lee contratos desde archivo Excel
  Future<List<ContractModel>> readContractsFromExcel(String filePath) async {
    final bytes = await File(filePath).readAsBytes();
    final excel = Excel.decodeBytes(bytes);
    
    // Tomar primera hoja
    final sheet = excel.tables.values.first;
    if (sheet.rows.length < 2) {
      return [];
    }
    
    // Leer encabezados y normalizar
    final headerRow = sheet.rows.first;
    final headers = <String>[];
    final columnIndex = <String, int>{};
    
    for (int i = 0; i < headerRow.length; i++) {
      final rawValue = _getCellValue(headerRow[i]);
      final normalized = TextNormalizer.normalizeKey(rawValue);
      final aliased = RaiConstants.columnAliases[normalized] ?? normalized;
      headers.add(aliased);
      columnIndex[aliased] = i;
    }
    
    // Validar columnas obligatorias
    final missingColumns = <String>[];
    for (final required in RaiConstants.requiredExcelColumns) {
      if (!columnIndex.containsKey(required)) {
        missingColumns.add(required);
      }
    }
    
    if (missingColumns.isNotEmpty) {
      throw Exception('Faltan columnas obligatorias: ${missingColumns.join(', ')}');
    }
    
    // Leer filas de datos
    final contracts = <ContractModel>[];
    
    for (int rowIndex = 1; rowIndex < sheet.rows.length; rowIndex++) {
      final row = sheet.rows[rowIndex];
      
      // Obtener valores usando índice de columnas
      final contrato = TextNormalizer.normalizeText(_getCellValue(row[columnIndex['contrato']!]));
      final documento = TextNormalizer.normalizeText(_getCellValue(row[columnIndex['documento']!]));
      final fechaRaw = _getCellValue(row[columnIndex['fecha_operacion']!]);
      
      // Omitir filas sin campos clave
      if (contrato.isEmpty || documento.isEmpty || fechaRaw == null || fechaRaw.toString().isEmpty) {
        continue;
      }
      
      try {
        final nombreIdx = columnIndex['nombre'];
        final familiaIdx = columnIndex['familia'];
        final montoIdx = columnIndex['monto'];
        final productoDescIdx = columnIndex['producto_descripcion'];
        final productoPesoIdx = columnIndex['producto_peso_total'];
        final contratoEstadoIdx = columnIndex['contrato_estado'];
        final joyeriaIdx = columnIndex['joyeria'];
        final ciudadIdx = columnIndex['ciudad'];
        final creadoPorIdx = columnIndex['creado_por'];

        final contract = ContractModel(
          contrato: contrato,
          monto: CurrencyFormatter.parseMoney(_getCellValue(row[montoIdx!])),
          fechaOperacion: DateFormatter.parseOperationDate(fechaRaw),
          documento: documento,
          nombre: TextNormalizer.normalizeText(_getCellValue(row[nombreIdx!])) ?? '',
          familia: TextNormalizer.normalizeText(_getCellValue(row[familiaIdx!])) ?? '',
          productoDescripcion: productoDescIdx != null
              ? TextNormalizer.normalizeText(_getCellValue(row[productoDescIdx])) ?? ''
              : '',
          productoPesoTotal: productoPesoIdx != null
              ? TextNormalizer.normalizeText(_getCellValue(row[productoPesoIdx])) ?? ''
              : '',
          contratoEstado: contratoEstadoIdx != null
              ? TextNormalizer.normalizeText(_getCellValue(row[contratoEstadoIdx])) ?? ''
              : '',
          joyeria: joyeriaIdx != null
              ? TextNormalizer.normalizeText(_getCellValue(row[joyeriaIdx])) ?? ''
              : '',
          ciudad: ciudadIdx != null
              ? TextNormalizer.normalizeText(_getCellValue(row[ciudadIdx])) ?? ''
              : '',
          creadoPor: creadoPorIdx != null
              ? TextNormalizer.normalizeText(_getCellValue(row[creadoPorIdx])) ?? ''
              : '',
          periodo: DateFormatter.getPeriod(DateFormatter.parseOperationDate(fechaRaw)),
        );
        contracts.add(contract);
      } catch (e) {
        // Omitir filas con errores de parsing
        continue;
      }
    }
    
    return contracts;
  }

  /// Convierte cualquier tipo de celda a dynamic de forma segura
  dynamic _getCellValue(Data? cell) {
    if (cell == null) return null;
    
    if (cell.value != null) {
      return cell.value;
    }
    
    return null;
  }
}
