import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/archive_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/expense_provider.dart';
import '../../widgets/layout/app_sidebar.dart';
import '../../widgets/layout/desktop_scaffold.dart';
import '../add_expense/add_expense_dialog.dart';
import '../home/widgets/expense_list_item.dart';
import '../home/widgets/month_total_card.dart';
import '../edit_expense/edit_expense_dialog.dart';

/// Archive detail screen UI.
class ArchiveDetailScreen extends ConsumerWidget {
  final int year;
  final int month;
  const ArchiveDetailScreen({
    super.key,
    required this.year,
    required this.month,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final archiveAsync = ref.watch(
      archiveDetailProvider((year: year, month: month)),
    );

    return DesktopScaffold(
      sidebar: AppSidebar(
        username: ref.watch(currentUserProvider).value?.username ?? 'User',
        selectedIndex: 2,

        onDashboardTap: () {
          Navigator.pushReplacementNamed(context, '/home');
        },

        onArchiveTap: () {
          Future.delayed(const Duration(milliseconds: 100), () {
            if (!context.mounted) {
              return;
            }
            Navigator.pushReplacementNamed(context, '/history');
          });
        },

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

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 28),
        child: archiveAsync.when(
          data: (archiveDetail) {
            final archive = archiveDetail.archive;
            final expenses = archiveDetail.expenses;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    archive.monthName,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Detailed monthly expense breakdown.',
                    style: TextStyle(color: Colors.black54, fontSize: 15),
                  ),

                  const SizedBox(height: 32),

                  MonthTotalCard(
                    total: archive.total,
                    monthYear: archive.monthName,
                  ),

                  const SizedBox(height: 36),

                  const Text(
                    'Expenses',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 18),

                  expenses.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: Text('No archived expenses found.'),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: expenses.length,
                          itemBuilder: (context, index) {
                            final expense = expenses[index];

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: ExpenseListItem(
                                description: expense.description,
                                amount: expense.amount,
                                date: expense.createdAt,
                                onEdit: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return EditExpenseDialog(
                                        expense: expense,
                                      );
                                    },
                                  );
                                },
                                onDelete: () async {
                                  final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),

                                        title: const Text('Delete Expense'),
                                        content: const Text(
                                          'Are you sure you want to delete this expense?',
                                        ),

                                        actionsAlignment: MainAxisAlignment.end,

                                        actions: [
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context, false);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.white,
                                              foregroundColor: Colors.black87,
                                              elevation: 0,
                                              side: const BorderSide(
                                                color: Color(0xFFE5E7EB),
                                              ),
                                              minimumSize: const Size(90, 42),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),

                                            child: const Text('Cancel'),
                                          ),

                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context, true);
                                            },

                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(
                                                0xFFDC2626,
                                              ),
                                              foregroundColor: Colors.white,
                                              minimumSize: const Size(90, 42),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),

                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      );
                                    },
                                  );

                                  if (confirmed != true) {
                                    return;
                                  }

                                  final isLastExpense = expenses.length == 1;

                                  await ref
                                      .read(expenseRepositoryProvider)
                                      .deleteExpense(expense.id);

                                  if (!context.mounted) {
                                    return;
                                  }

                                  // Navigate FIRST if archive becomes empty
                                  if (isLastExpense) {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/history',
                                    );
                                  }

                                  // THEN refresh providers
                                  ref.invalidate(
                                    archiveDetailProvider((
                                      year: year,
                                      month: month,
                                    )),
                                  );

                                  ref.invalidate(expensesThisMonthProvider);
                                  ref.invalidate(monthTotalProvider);
                                  ref.invalidate(allArchivesProvider);
                                },
                              ),
                            );
                          },
                        ),
                ],
              ),
            );
          },

          loading: () {
            return const Center(child: CircularProgressIndicator());
          },

          error: (_, _) {
            return const Center(child: Text('Failed to load archive.'));
          },
        ),
      ),
    );
  }
}
