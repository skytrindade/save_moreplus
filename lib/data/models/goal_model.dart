class GoalModel {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final double targetAmount;
  final double currentAmount;
  final String? icon;
  final String? color;
  final DateTime? targetDate;
  final GoalStatus status;
  final int priority;
  final bool isSynced;
  final DateTime createdAt;
  final DateTime updatedAt;

  GoalModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.targetAmount,
    this.currentAmount = 0.0,
    this.icon,
    this.color,
    this.targetDate,
    this.status = GoalStatus.active,
    this.priority = 1,
    this.isSynced = false,
    required this.createdAt,
    required this.updatedAt,
  });

  double get progressPercentage {
    if (targetAmount == 0) return 0.0;
    return (currentAmount / targetAmount).clamp(0.0, 1.0);
  }

  double get remainingAmount => targetAmount - currentAmount;

  String get progressPercentageText => '${(progressPercentage * 100).round()}%';

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'target_amount': targetAmount,
      'current_amount': currentAmount,
      'icon': icon,
      'color': color,
      'target_date': targetDate?.toIso8601String(),
      'status': status.name,
      'priority': priority,
      'is_synced': isSynced,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory GoalModel.fromJson(Map<String, dynamic> json) {
    return GoalModel(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      description: json['description'],
      targetAmount: (json['target_amount'] as num).toDouble(),
      currentAmount: (json['current_amount'] as num?)?.toDouble() ?? 0.0,
      icon: json['icon'],
      color: json['color'],
      targetDate: json['target_date'] != null 
          ? DateTime.parse(json['target_date'])
          : null,
      status: GoalStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => GoalStatus.active,
      ),
      priority: json['priority'] ?? 1,
      isSynced: json['is_synced'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  GoalModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    double? targetAmount,
    double? currentAmount,
    String? icon,
    String? color,
    DateTime? targetDate,
    GoalStatus? status,
    int? priority,
    bool? isSynced,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GoalModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      targetDate: targetDate ?? this.targetDate,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      isSynced: isSynced ?? this.isSynced,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum GoalStatus { active, paused, completed, cancelled }

// lib/data/models/savings_stats_model.dart

// lib/data/models/transaction_model.dart

// lib/presentation/widgets/goals/widgets/progress_circle_widget.dart
