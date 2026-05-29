import 'expense.dart';
import 'monthly_archive.dart';

/// Represents archive details with expenses.
class ArchiveDetail {
  final MonthlyArchive archive;
  final List<Expense> expenses;

  /// Creates archive detail model.
  const ArchiveDetail({required this.archive, required this.expenses});
}
