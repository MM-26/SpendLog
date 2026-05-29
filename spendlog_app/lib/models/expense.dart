/// Represents an expense item.
class Expense {
  final String id;
  final String description;
  final double amount;
  final DateTime createdAt;

  /// Creates an expense model.
  const Expense({
    required this.id,
    required this.description,
    required this.amount,
    required this.createdAt,
  });

  /// Creates an Expense from JSON.
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Converts Expense to JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'amount': amount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
