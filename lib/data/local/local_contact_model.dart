class LocalContacts {
  final int? id;
  final String name;
  final String number;
  final double amount;
  final String type;
  final DateTime date;
  final String? description;
  final int isSynced;

  const LocalContacts({
    this.id,
    required this.name,
    required this.number,
    required this.amount,
    required this.type,
    required this.date,
    this.description,
    this.isSynced = 0,
  });

  factory LocalContacts.fromJson(Map<String, dynamic> json) {
    return LocalContacts(
      id: json['id'],
      name: json['name'],
      number: json['number'],
      amount: (json['amount'] as num).toDouble(),
      type: json['type'],
      description: json['description'],
      isSynced: json['is_synced'] ?? 0,
      date: DateTime.parse(json['date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'number': number,
      'amount': amount,
      'type': type,
      'date': date.toIso8601String(),
      'description': description,
      'is_synced': isSynced,
    };
  }
}