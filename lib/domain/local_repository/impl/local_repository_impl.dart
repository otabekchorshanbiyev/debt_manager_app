import '../../../app/service/local_storage_service/local_storage_service.dart';
import '../../../data/local/local_debt_model.dart';
import '../local_repository.dart';

class LocalRepositoryImpl implements LocalRepository {
  final LocalStorageService _dbService = LocalStorageService.instance;

  @override
  Future<int> saveDebt(LocalDebtModel debt) async {
    final db = await _dbService.database;
    return await db.insert('debts', debt.toJson());
  }

  @override
  Future<List<LocalDebtModel>> getAllDebts() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'debts',
      orderBy: 'date DESC',
    );

    return maps.map((map) => LocalDebtModel.fromJson(map)).toList();
  }

  @override
  Future<List<LocalDebtModel>> getUnsyncedDebts() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'debts',
      where: 'is_synced = ?',
      whereArgs: [0],
    );
    return maps.map((map) => LocalDebtModel.fromJson(map)).toList();
  }

  @override
  Future<void> updateSyncStatus(int id, bool status) async {
    final db = await _dbService.database;
    await db.update(
      'debts',
      {'is_synced': status ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> deleteDebt(int id) async {
    final db = await _dbService.database;
    await db.delete('debts', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<double> getTotalAmount(String type) async {
    final db = await _dbService.database;
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM debts WHERE type = ?',
      [type],
    );
    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }
}
