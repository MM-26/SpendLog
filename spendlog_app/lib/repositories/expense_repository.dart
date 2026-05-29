import 'package:dio/dio.dart';
import '../core/api/api_client.dart';
import '../core/api/api_constants.dart';
import '../models/expense.dart';

/// Handles expense API operations.
class ExpenseRepository {
  final ApiClient _apiClient;

  /// Creates expense repository.
  ExpenseRepository(this._apiClient);

  /// Gets current month expenses.
  Future<List<Expense>> getCurrentMonthExpenses() async {
    Response<dynamic> response = await _apiClient.dio.get(
      ApiConstants.currentMonthExpenses,
    );

    List<dynamic> data = response.data as List<dynamic>;

    return data
        .map((item) => Expense.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Gets current month total.
  Future<double> getMonthlyTotal() async {
    Response<dynamic> response = await _apiClient.dio.get(
      ApiConstants.monthlyTotal,
    );

    return (response.data['total'] as num).toDouble();
  }

  /// Creates a new expense.
  Future<void> addExpense({
    required String description,
    required double amount,
  }) async {
    await _apiClient.dio.post(
      ApiConstants.expenses,
      data: {'description': description, 'amount': amount},
    );
  }

  /// Deletes an expense.
  Future<void> deleteExpense(String expenseId) async {
    await _apiClient.dio.delete('${ApiConstants.expenses}/$expenseId');
  }

  /// Updates an expense.
  Future<void> updateExpense({
    required String expenseId,
    required String description,
    required double amount,
  }) async {
    await _apiClient.dio.put(
      '${ApiConstants.expenses}/$expenseId',
      data: {'description': description, 'amount': amount},
    );
  }
}
