import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/archive_detail.dart';
import '../models/monthly_archive.dart';
import '../repositories/archive_repository.dart';
import 'auth_provider.dart';

/// Provides ArchiveRepository instance.
final archiveRepositoryProvider = Provider<ArchiveRepository>((ref) {
  return ArchiveRepository(ref.read(apiClientProvider));
});

/// Provides all monthly archives.
final allArchivesProvider = FutureProvider<List<MonthlyArchive>>((ref) async {
  return ref.read(archiveRepositoryProvider).getArchives();
});

/// Provides archive detail data.
final archiveDetailProvider =
    FutureProvider.family<ArchiveDetail, ({int year, int month})>((
      ref,
      params,
    ) async {
      List<MonthlyArchive> archives = await ref
          .read(archiveRepositoryProvider)
          .getArchives();

      MonthlyArchive archive = archives.firstWhere(
        (item) => item.year == params.year && item.month == params.month,
      );

      final expenses = await ref
          .read(archiveRepositoryProvider)
          .getArchiveExpenses(year: params.year, month: params.month);

      return ArchiveDetail(archive: archive, expenses: expenses);
    });
