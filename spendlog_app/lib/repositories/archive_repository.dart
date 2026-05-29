import 'package:dio/dio.dart';

import '../core/api/api_client.dart';
import '../core/api/api_constants.dart';
import '../models/expense.dart';
import '../models/monthly_archive.dart';

/// Handles archive API operations.
class ArchiveRepository {
  final ApiClient _apiClient;

  /// Creates archive repository.
  ArchiveRepository(this._apiClient);

  /// Gets all monthly archives.
  Future<List<MonthlyArchive>> getArchives() async {
    Response<dynamic> response = await _apiClient.dio.get(
      ApiConstants.archives,
    );

    List<dynamic> data = response.data as List<dynamic>;

    return data
        .map((item) => MonthlyArchive.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Gets expenses for an archived month.
  Future<List<Expense>> getArchiveExpenses({
    required int year,
    required int month,
  }) async {
    Response<dynamic> response = await _apiClient.dio.get(
      '${ApiConstants.archives}/'
      '$year/$month/expenses',
    );

    List<dynamic> data = response.data as List<dynamic>;

    return data
        .map((item) => Expense.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
