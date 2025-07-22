class TransactionModel {
  final String id;
  final String goalId;
  final String userId;
  final double amount;
  final TransactionType type;
  final String? description;
  final bool isSynced;
  final DateTime transactionDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  TransactionModel({
    required this.id,
    required this.goalId,
    required this.userId,
    required this.amount,
    required this.type,
    this.description,
    this.isSynced = false,
    required this.transactionDate,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'goal_id': goalId,
      'user_id': userId,
      'amount': amount,
      'type': type.name,
      'description': description,
      'is_synced': isSynced,
      'transaction_date': transactionDate.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      goalId: json['goal_id'],
      userId: json['user_id'],
      amount: (json['amount'] as num).toDouble(),
      type: TransactionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => TransactionType.deposit,
      ),
      description: json['description'],
      isSynced: json['is_synced'] ?? false,
      transactionDate: DateTime.parse(json['transaction_date']),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

enum TransactionType { deposit, withdrawal }
