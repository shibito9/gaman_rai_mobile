import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// Helper para gestión de base de datos SQLite
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  /// Nombre de la base de datos
  static const String _databaseName = 'gaman_rai_mobile.db';

  /// Versión de la base de datos
  static const int _databaseVersion = 1;

  /// Obtiene la instancia de la base de datos
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Inicializa la base de datos
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  /// Crea las tablas iniciales
  Future<void> _onCreate(Database db, int version) async {
    // Tabla rai_history
    await db.execute('''
      CREATE TABLE rai_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        roi_number INTEGER NOT NULL,
        type TEXT NOT NULL,
        contract TEXT,
        document TEXT,
        client TEXT,
        operation_date TEXT,
        amount REAL,
        period TEXT,
        pdf_path TEXT,
        generated_at TEXT NOT NULL
      )
    ''');

    // Tabla processed_contracts
    await db.execute('''
      CREATE TABLE processed_contracts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        contract TEXT UNIQUE NOT NULL,
        roi_number INTEGER NOT NULL,
        document TEXT,
        client TEXT,
        amount REAL,
        operation_date TEXT,
        created_at TEXT NOT NULL
      )
    ''');

    // Tabla processed_monthly
    await db.execute('''
      CREATE TABLE processed_monthly (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document TEXT NOT NULL,
        period TEXT NOT NULL,
        document_period_key TEXT UNIQUE NOT NULL,
        roi_number INTEGER NOT NULL,
        client TEXT,
        total_amount REAL,
        contracts_text TEXT,
        created_at TEXT NOT NULL
      )
    ''');

    // Tabla app_settings
    await db.execute('''
      CREATE TABLE app_settings (
        id INTEGER PRIMARY KEY,
        analyst_name TEXT,
        branch TEXT,
        city TEXT,
        company_name TEXT,
        threshold REAL,
        last_roi_number INTEGER,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Índices útiles
    await db.execute('CREATE INDEX idx_rai_history_type ON rai_history(type)');
    await db.execute('CREATE INDEX idx_rai_history_generated_at ON rai_history(generated_at DESC)');
  }

  /// Maneja upgrades de la base de datos
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // TODO: Implementar lógica de migración cuando se actualice la versión
  }

  /// TODO: Implementar método para insertar en rai_history
  Future<int> insertRaiHistory(Map<String, dynamic> data) async {
    // TODO: Implementar lógica de inserción
    final db = await database;
    return await db.insert('rai_history', data);
  }

  /// TODO: Implementar método para consultar rai_history
  Future<List<Map<String, dynamic>>> getRaiHistory() async {
    // TODO: Implementar lógica de consulta
    final db = await database;
    return await db.query('rai_history', orderBy: 'generated_at DESC');
  }

  /// TODO: Implementar método para insertar en processed_contracts
  Future<int> insertProcessedContract(Map<String, dynamic> data) async {
    // TODO: Implementar lógica de inserción
    final db = await database;
    return await db.insert('processed_contracts', data, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  /// TODO: Implementar método para verificar si contrato ya fue procesado
  Future<bool> isContractProcessed(String contract) async {
    // TODO: Implementar lógica de verificación
    final db = await database;
    final result = await db.query(
      'processed_contracts',
      where: 'contract = ?',
      whereArgs: [contract],
    );
    return result.isNotEmpty;
  }

  /// TODO: Implementar método para insertar en processed_monthly
  Future<int> insertProcessedMonthly(Map<String, dynamic> data) async {
    // TODO: Implementar lógica de inserción
    final db = await database;
    return await db.insert('processed_monthly', data, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  /// TODO: Implementar método para verificar si periodo mensual ya fue procesado
  Future<bool> isMonthlyProcessed(String document, String period) async {
    // TODO: Implementar lógica de verificación
    final db = await database;
    final result = await db.query(
      'processed_monthly',
      where: 'document = ? AND period = ?',
      whereArgs: [document, period],
    );
    return result.isNotEmpty;
  }

  /// TODO: Implementar método para guardar configuración
  Future<int> saveAppSettings(Map<String, dynamic> data) async {
    // TODO: Implementar lógica de guardado
    final db = await database;
    // Primero verificar si existe configuración
    final existing = await db.query('app_settings');
    if (existing.isEmpty) {
      return await db.insert('app_settings', data);
    } else {
      return await db.update('app_settings', data, where: 'id = ?', whereArgs: [existing.first['id']]);
    }
  }

  /// TODO: Implementar método para obtener configuración
  Future<Map<String, dynamic>?> getAppSettings() async {
    // TODO: Implementar lógica de consulta
    final db = await database;
    final result = await db.query('app_settings');
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  /// TODO: Implementar método para actualizar último ROI
  Future<int> updateLastRoiNumber(int roiNumber) async {
    // TODO: Implementar lógica de actualización
    final db = await database;
    return await db.update(
      'app_settings',
      {'last_roi_number': roiNumber, 'updated_at': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [1],
    );
  }

  /// Cierra la base de datos
  Future<void> close() async {
    final db = await database;
    await db.close();
  }

  /// Limpia la base de datos para testing (PRECAUCIÓN: solo usar en desarrollo/testing)
  Future<void> clearDatabaseForTesting() async {
    final db = await database;
    await db.delete('rai_history');
    await db.delete('processed_contracts');
    await db.delete('processed_monthly');
    await db.delete('app_settings');
  }
}
