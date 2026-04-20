class LocalDebtModel {
  final int? id;
  final String name;
  final String number;
  final double amount;
  final String type; // 'debt' yoki 'credit'
  final DateTime date;
  final String? description;
  final int isSynced; // 0 yoki 1

  LocalDebtModel({
    this.id,
    required this.number,
    required this.name,
    required this.amount,
    required this.type,
    required this.date,
    this.description,
    this.isSynced = 0,
  });

  factory LocalDebtModel.fromJson(Map<String, dynamic> json) {
    return LocalDebtModel(
      id: json['id'],
      name: json['name'],
      number: json['number'],
      amount: json['amount'].toDouble(),
      type: json['type'],
      date: DateTime.parse(json['date']),
      description: json['description'],
      isSynced: json['is_synced'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'number': number,
      'name': name,
      'amount': amount,
      'type': type,
      'date': date.toIso8601String(),
      'description': description,
      'is_synced': isSynced,
    };
  }
}