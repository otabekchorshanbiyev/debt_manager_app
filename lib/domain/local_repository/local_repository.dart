import '../../data/local/local_debt_model.dart';

abstract class LocalRepository {
  Future<int> saveDebt(LocalDebtModel debt); // Model qabul qiladi
  Future<List<LocalDebtModel>> getAllDebts(); // Model listini qaytaradi
  Future<List<LocalDebtModel>> getUnsyncedDebts();

  Future<void> updateSyncStatus(int id, bool status);

  Future<void> deleteDebt(int id);

  Future<double> getTotalAmount(String type);
}
