import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalStorageService {
  static final LocalStorageService instance = LocalStorageService._init();
  static Database? _database;

  LocalStorageService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('debts.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE debts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        amount REAL NOT NULL,
        type TEXT NOT NULL, -- 'debt' or 'credit'
        date TEXT NOT NULL,
        description TEXT
      )
    ''');
  }

  // --- CRUD OPERATIONS ---

  // 1. Create: Add a new debt
  Future<int> createDebt(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('debts', row);
  }

  // 2. Read: Get all debts
  Future<List<Map<String, dynamic>>> fetchAllDebts() async {
    final db = await instance.database;
    return await db.query('debts', orderBy: 'date DESC');
  }

  // 3. Update: Edit a debt
  Future<int> updateDebt(Map<String, dynamic> row) async {
    final db = await instance.database;
    int id = row['id'];
    return await db.update(
      'debts',
      row,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // 4. Delete: Remove a debt
  Future<int> deleteDebt(int id) async {
    final db = await instance.database;
    return await db.delete(
      'debts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Helper: Close database
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}