import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../repositories/expense_repository.dart';
import 'auth_provider.dart';

/// Provides ExpenseRepository instance.
final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository(ref.read(apiClientProvider));
});

/// Provides current month expenses.
final expensesThisMonthProvider = FutureProvider<List<Expense>>((ref) async {
  return ref.read(expenseRepositoryProvider).getCurrentMonthExpenses();
});

/// Provides current month total.
final monthTotalProvider = FutureProvider<double>((ref) async {
  return ref.read(expenseRepositoryProvider).getMonthlyTotal();
});
