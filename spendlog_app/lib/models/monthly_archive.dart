/// Represents a monthly archive summary.
class MonthlyArchive {
  final String id;
  final int month;
  final int year;
  final double total;
  final String monthName;

  /// Creates a monthly archive model.
  const MonthlyArchive({
    required this.id,
    required this.month,
    required this.year,
    required this.total,
    required this.monthName,
  });

  /// Creates MonthlyArchive from JSON.
  factory MonthlyArchive.fromJson(Map<String, dynamic> json) {
    return MonthlyArchive(
      id: json['id'] as String,
      month: json['month'] as int,
      year: json['year'] as int,
      total: (json['total'] as num).toDouble(),
      monthName: json['monthName'] as String,
    );
  }

  /// Converts MonthlyArchive to JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'month': month,
      'year': year,
      'total': total,
      'monthName': monthName,
    };
  }
}
