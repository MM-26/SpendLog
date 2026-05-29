import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/expense_provider.dart';
import '../../providers/archive_provider.dart';
import '../add_expense/add_expense_dialog.dart';
import '../../widgets/layout/app_sidebar.dart';
import '../../widgets/layout/desktop_scaffold.dart';
import 'widgets/expense_list_item.dart';
import 'widgets/month_total_card.dart';
import '../edit_expense/edit_expense_dialog.dart';

/// Home screen UI.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(expensesThisMonthProvider);

    final totalAsync = ref.watch(monthTotalProvider);

    return DesktopScaffold(
      sidebar: AppSidebar(
        username: ref.watch(currentUserProvider).value?.username ?? 'User',

        selectedIndex: 0,

        onDashboardTap: () {},

        onArchiveTap: () {
          Navigator.pushNamed(context, '/history');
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

      child: Container(
        color: const Color(0xFFF7F8FC),

        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 34),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Header
              const SizedBox(height: 34),

              totalAsync.when(
                data: (total) {
                  return MonthTotalCard(
                    total: total,

                    monthYear: 'Current Month',
                  );
                },

                loading: () {
                  return const Center(child: CircularProgressIndicator());
                },

                error: (_, _) {
                  return const SizedBox();
                },
              ),

              const SizedBox(height: 42),

              const Text(
                'Recent Expenses',

                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 22),

              expensesAsync.when(
                data: (expenses) {
                  if (expenses.isEmpty) {
                    return Container(
                      width: double.infinity,

                      padding: const EdgeInsets.symmetric(vertical: 80),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(28),
                      ),

                      child: const Column(
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,

                            size: 52,

                            color: Colors.black26,
                          ),

                          SizedBox(height: 18),

                          Text(
                            'No expenses added yet.',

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
                    itemCount: expenses.length,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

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
                                return EditExpenseDialog(expense: expense);
                              },
                            );
                          },
                          onDelete: () async {
                            final confirmed = await showDialog<bool>(
                              context: context,

                              builder: (context) {
                                return AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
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
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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

                            await ref
                                .read(expenseRepositoryProvider)
                                .deleteExpense(expense.id);

                            ref.invalidate(expensesThisMonthProvider);
                            ref.invalidate(monthTotalProvider);
                            ref.invalidate(allArchivesProvider);
                          },
                        ),
                      );
                    },
                  );
                },

                loading: () {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: CircularProgressIndicator(),
                    ),
                  );
                },

                error: (_, _) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 50),
                    child: const Center(
                      child: Text('Failed to load expenses.'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
