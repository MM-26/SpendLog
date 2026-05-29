/// Centralized API constants.
abstract final class ApiConstants {
  /// Base API URL.
  static const String baseUrl = 'http://localhost:5000/api';

  /// Auth endpoints.
  static const String login = '/auth/login';

  static const String register = '/auth/register';

  /// Expense endpoints.
  static const String currentMonthExpenses = '/expenses/current-month';

  static const String monthlyTotal = '/expenses/monthly-total';

  static const String expenses = '/expenses';

  /// Archive endpoints.
  static const String archives = '/archives';
}
