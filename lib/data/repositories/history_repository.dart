import 'package:sqflite/sqflite.dart';
import '../database/database_helper.dart';
import '../models/rai_record_model.dart';
import '../models/monthly_rai_model.dart';
import '../models/processed_contract_model.dart';
import '../models/processed_monthly_model.dart';
import '../models/app_settings_model.dart';

/// Repositorio para gestión del historial, duplicados y configuración
class HistoryRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // ==================== HISTORIAL ====================

  /// Inserta un registro RAI diario en el historial
  Future<int> insertDailyRaiHistory(RaiRecordModel record) async {
    final db = await _databaseHelper.database;
    final data = {
      'roi_number': record.roiNumber,
      'type': record.type,
      'contract': record.contrato,
      'document': record.documento,
      'client': record.cliente,
      'operation_date': record.fechaOperacion?.toIso8601String(),
      'amount': record.monto,
      'period': null, // RAI diario no tiene periodo
      'pdf_path': record.pdfPath,
      'generated_at': DateTime.now().toIso8601String(),
    };
    return await db.insert('rai_history', data);
  }

  /// Inserta un registro RAI mensual en el historial
  Future<int> insertMonthlyRaiHistory(MonthlyRaiModel record) async {
    final db = await _databaseHelper.database;
    return await db.insert('rai_history', record.toMap());
  }

  /// Obtiene todo el historial de reportes generados
  Future<List<Map<String, dynamic>>> getRaiHistory() async {
    final db = await _databaseHelper.database;
    return await db.query('rai_history', orderBy: 'generated_at DESC');
  }

  /// Filtra el historial por tipo de RAI (daily/monthly)
  Future<List<Map<String, dynamic>>> getHistoryByType(String type) async {
    final db = await _databaseHelper.database;
    return await db.query(
      'rai_history',
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'generated_at DESC',
    );
  }

  // ==================== DUPLICADOS DIARIOS ====================

  /// Verifica si un contrato ya fue procesado
  Future<bool> isContractProcessed(String contract) async {
    final db = await _databaseHelper.database;
    final result = await db.query(
      'processed_contracts',
      where: 'contract = ?',
      whereArgs: [contract],
    );
    return result.isNotEmpty;
  }

  /// Guarda un contrato procesado
  Future<int> saveProcessedContract(ProcessedContractModel model) async {
    final db = await _databaseHelper.database;
    final data = {
      'contract': model.contrato,
      'roi_number': model.roiNumber,
      'document': model.documento,
      'client': model.cliente,
      'amount': model.monto,
      'operation_date': model.fechaOperacion?.toIso8601String(),
      'created_at': model.createdAt?.toIso8601String(),
    };
    return await db.insert(
      'processed_contracts',
      data,
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  /// Obtiene un contrato procesado por número de contrato
  Future<ProcessedContractModel?> getProcessedContract(String contract) async {
    final db = await _databaseHelper.database;
    final result = await db.query(
      'processed_contracts',
      where: 'contract = ?',
      whereArgs: [contract],
    );
    if (result.isNotEmpty) {
      return ProcessedContractModel.fromMap(result.first);
    }
    return null;
  }

  // ==================== DUPLICADOS MENSUALES ====================

  /// Verifica si un periodo mensual ya fue procesado
  Future<bool> isMonthlyProcessed(String documentPeriodKey) async {
    final db = await _databaseHelper.database;
    final result = await db.query(
      'processed_monthly',
      where: 'document_period_key = ?',
      whereArgs: [documentPeriodKey],
    );
    return result.isNotEmpty;
  }

  /// Guarda un registro mensual procesado
  Future<int> saveProcessedMonthly(ProcessedMonthlyModel model) async {
    final db = await _databaseHelper.database;
    return await db.insert(
      'processed_monthly',
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  /// Obtiene un registro mensual procesado por clave documento_periodo
  Future<ProcessedMonthlyModel?> getProcessedMonthly(String documentPeriodKey) async {
    final db = await _databaseHelper.database;
    final result = await db.query(
      'processed_monthly',
      where: 'document_period_key = ?',
      whereArgs: [documentPeriodKey],
    );
    if (result.isNotEmpty) {
      return ProcessedMonthlyModel.fromMap(result.first);
    }
    return null;
  }

  // ==================== CONFIGURACIÓN ====================

  /// Obtiene la configuración de la aplicación
  /// Si no existe, crea una usando AppSettingsModel.defaultSettings()
  Future<AppSettingsModel> getSettings() async {
    final db = await _databaseHelper.database;
    final result = await db.query('app_settings');
    
    if (result.isNotEmpty) {
      return AppSettingsModel.fromMap(result.first);
    }
    
    // Si no existe, crear configuración por defecto
    final defaultSettings = AppSettingsModel.defaultSettings();
    await db.insert('app_settings', defaultSettings.toMap());
    return defaultSettings;
  }

  /// Guarda la configuración de la aplicación
  /// Inserta o actualiza usando id = 1
  Future<int> saveSettings(AppSettingsModel settings) async {
    final db = await _databaseHelper.database;
    final existing = await db.query('app_settings');
    
    if (existing.isEmpty) {
      return await db.insert('app_settings', settings.toMap());
    } else {
      return await db.update(
        'app_settings',
        settings.toMap(),
        where: 'id = ?',
        whereArgs: [1],
      );
    }
  }

  /// Obtiene el último número ROI usado
  Future<int> getLastRoiNumber() async {
    final settings = await getSettings();
    return settings.lastRoiNumber;
  }

  /// Actualiza el último número ROI usado
  Future<void> updateLastRoiNumber(int value) async {
    final db = await _databaseHelper.database;
    await db.update(
      'app_settings',
      {
        'last_roi_number': value,
        'updated_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [1],
    );
  }
}
