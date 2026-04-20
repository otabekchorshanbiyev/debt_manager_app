
class LocalDebtPaymentModel {
  final int? id; // local id
  final String uuid; // unique id (sync uchun)
  final String debtId; // FK (debt uuid)
  final double amount;
  final DateTime? dueDate;
  final String status; // pending | paid | overdue
  final DateTime createdAt;
  final int isSynced;

  const LocalDebtPaymentModel({
    this.id,
    required this.uuid,
    required this.debtId,
    required this.amount,
    this.dueDate,
    required this.status,
    required this.createdAt,
    this.isSynced = 0,
  });

  factory LocalDebtPaymentModel.fromJson(Map<String, dynamic> json) {
    return LocalDebtPaymentModel(
      id: json['id'],
      uuid: json['uuid'],
      debtId: json['debt_id'],
      amount: (json['amount'] as num).toDouble(),
      dueDate: json['due_date'] != null
          ? DateTime.parse(json['due_date'])
          : null,
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      isSynced: json['is_synced'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'debt_id': debtId,
      'amount': amount,
      'due_date': dueDate?.toIso8601String(),
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'is_synced': isSynced,
    };
  }
}