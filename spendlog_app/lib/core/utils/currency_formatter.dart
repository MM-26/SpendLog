import 'package:intl/intl.dart';

/// Formats currency values for the app.
abstract final class CurrencyFormatter {
  static final NumberFormat _formatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  /// Formats a numeric amount into
  /// Indian Rupee currency format.
  static String format(double amount) {
    return _formatter.format(amount);
  }
}
