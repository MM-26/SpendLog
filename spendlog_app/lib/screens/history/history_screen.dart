import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/archive_provider.dart';

import '../../providers/auth_provider.dart';

import '../../providers/expense_provider.dart';

import '../../widgets/layout/app_sidebar.dart';

import '../../widgets/layout/desktop_scaffold.dart';

import '../../core/utils/currency_formatter.dart';

import '../add_expense/add_expense_dialog.dart';

/// Archive screen UI.
class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final archivesAsync = ref.watch(allArchivesProvider);

    return DesktopScaffold(
      sidebar: AppSidebar(
        username: ref.watch(currentUserProvider).value?.username ?? 'User',

        selectedIndex: 2,

        onDashboardTap: () {
          Navigator.pushReplacementNamed(context, '/home');
        },

        onArchiveTap: () {},

        onAddExpenseTap: () {
          showDialog(
            context: context,

            builder: (context) {
              return const AddExpenseDialog();
            },
          );
        },

        onLogoutTap: () async {
          await ref.read(authRepositoryProvider).logout();

          ref.read(authStateProvider.notifier).state = false;

          ref.invalidate(expensesThisMonthProvider);

          ref.invalidate(monthTotalProvider);

          ref.invalidate(allArchivesProvider);

          ref.invalidate(currentUserProvider);

          if (!context.mounted) {
            return;
          }

          Navigator.pushReplacementNamed(context, '/login');
        },
      ),

      child: Container(
        color: const Color(0xFFF7F8FC),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 34),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'Archive',

                style: TextStyle(
                  fontSize: 36,

                  fontWeight: FontWeight.bold,

                  height: 1,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'View and explore your previous monthly expenses.',

                style: TextStyle(
                  color: Colors.black54,

                  fontSize: 15.5,

                  height: 1.6,
                ),
              ),

              const SizedBox(height: 38),

              Expanded(
                child: archivesAsync.when(
                  data: (archives) {
                    if (archives.isEmpty) {
                      return Container(
                        width: double.infinity,

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(28),
                        ),

                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.folder_open_rounded,

                              size: 60,

                              color: Colors.black26,
                            ),

                            SizedBox(height: 18),

                            Text(
                              'No archives available.',

                              style: TextStyle(
                                color: Colors.black54,

                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: archives.length,

                      itemBuilder: (context, index) {
                        final archive = archives[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 18),

                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/archive-detail',

                                arguments: {
                                  'year': archive.year,

                                  'month': archive.month,
                                },
                              );
                            },

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 26,

                                vertical: 24,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.circular(28),

                                border: Border.all(
                                  color: const Color(0xFFF1F2F6),
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.035,
                                    ),

                                    blurRadius: 24,

                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),

                              child: Stack(
                                children: [
                                  Positioned(
                                    top: -40,
                                    right: -10,

                                    child: Container(
                                      width: 120,

                                      height: 120,

                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,

                                        color: const Color(
                                          0xFF7B61FF,
                                        ).withValues(alpha: 0.04),
                                      ),
                                    ),
                                  ),

                                  Row(
                                    children: [
                                      Container(
                                        width: 60,

                                        height: 60,

                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFF1EEFF),
                                              Color(0xFFE6DFFF),
                                            ],
                                          ),

                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),

                                        child: const Icon(
                                          Icons.calendar_month_rounded,

                                          color: Color(0xFF7B61FF),

                                          size: 28,
                                        ),
                                      ),

                                      const SizedBox(width: 18),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                          children: [
                                            Text(
                                              archive.monthName,

                                              style: const TextStyle(
                                                fontSize: 18.5,

                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(height: 7),

                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.schedule_rounded,

                                                  size: 14,

                                                  color: Colors.black38,
                                                ),

                                                const SizedBox(width: 6),

                                                Text(
                                                  'Archived ${archive.year}',

                                                  style: const TextStyle(
                                                    color: Colors.black45,

                                                    fontSize: 13.5,

                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(width: 16),

                                      Text(
                                        CurrencyFormatter.format(archive.total),

                                        style: const TextStyle(
                                          color: Color(0xFF16A34A),

                                          fontWeight: FontWeight.bold,

                                          fontSize: 19,
                                        ),
                                      ),

                                      const SizedBox(width: 14),

                                      const Icon(
                                        Icons.arrow_forward_ios_rounded,

                                        size: 18,

                                        color: Colors.black38,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },

                  loading: () {
                    return const Center(child: CircularProgressIndicator());
                  },

                  error: (_, _) {
                    return const Center(
                      child: Text('Failed to load archives.'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
