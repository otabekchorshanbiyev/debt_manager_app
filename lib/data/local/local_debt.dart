class LocalDebt {
  final int? id; // local DB id
  final String uuid; // global unique id (sync uchun)
  final String contactId; // FK (contact uuid)
  final String direction; // lent | borrowed
  final double totalAmount;
  final String currency; // UZS, USD
  final String category;
  final String? description;
  final String status; // active | paid | partial
  final DateTime? dueDate;
  final DateTime createdAt;
  final int isSynced;

  const LocalDebt({
    this.id,
    required this.uuid,
    required this.contactId,
    required this.direction,
    required this.totalAmount,
    required this.currency,
    required this.category,
    this.description,
    required this.status,
    this.dueDate,
    required this.createdAt,
    this.isSynced = 0,
  });

  factory LocalDebt.fromJson(Map<String, dynamic> json) {
    return LocalDebt(
      id: json['id'],
      uuid: json['uuid'],
      contactId: json['contact_id'],
      direction: json['direction'],
      totalAmount: (json['total_amount'] as num).toDouble(),
      currency: json['currency'],
      category: json['category'],
      description: json['description'],
      status: json['status'],
      dueDate: json['due_date'] != null
          ? DateTime.parse(json['due_date'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      isSynced: json['is_synced'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'contact_id': contactId,
      'direction': direction,
      'total_amount': totalAmount,
      'currency': currency,
      'category': category,
      'description': description,
      'status': status,
      'due_date': dueDate?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'is_synced': isSynced,
    };
  }
}