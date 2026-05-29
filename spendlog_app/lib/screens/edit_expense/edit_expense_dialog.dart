import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/expense.dart';
import '../../providers/archive_provider.dart';
import '../../providers/expense_provider.dart';

/// Edit expense dialog UI.
class EditExpenseDialog extends ConsumerStatefulWidget {
  final Expense expense;

  const EditExpenseDialog({super.key, required this.expense});

  @override
  ConsumerState<EditExpenseDialog> createState() => _EditExpenseDialogState();
}

class _EditExpenseDialogState extends ConsumerState<EditExpenseDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _descriptionController;
  late final TextEditingController _amountController;

  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _descriptionController = TextEditingController(
      text: widget.expense.description,
    );

    _amountController = TextEditingController(
      text: widget.expense.amount.toString(),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _updateExpense() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await ref
          .read(expenseRepositoryProvider)
          .updateExpense(
            expenseId: widget.expense.id,
            description: _descriptionController.text.trim(),
            amount: double.parse(_amountController.text),
          );

      ref.invalidate(expensesThisMonthProvider);
      ref.invalidate(monthTotalProvider);
      ref.invalidate(allArchivesProvider);

      if (!mounted) {
        return;
      }

      Navigator.pop(context);
    } on DioException {
      setState(() {
        _errorMessage = 'Failed to update expense.';
      });
    } catch (_) {
      setState(() {
        _errorMessage = 'Something went wrong.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text('Edit Expense'),

      content: SizedBox(
        width: 550,

        child: Form(
          key: _formKey,

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              TextFormField(
                controller: _descriptionController,
                enabled: !_isLoading,
                autofocus: true,

                decoration: const InputDecoration(
                  labelText: 'What was it for?',
                  hintText: 'e.g., Grocery Shopping',
                  border: OutlineInputBorder(),
                ),

                maxLength: 200,

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _amountController,
                enabled: !_isLoading,
                decoration: const InputDecoration(
                  labelText: 'Amount (₹)',
                  border: OutlineInputBorder(),
                  prefixText: '₹ ',
                ),

                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                ],

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Must be greater than 0';
                  }
                  return null;
                },
              ),

              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
            ],
          ),
        ),
      ),

      actionsAlignment: MainAxisAlignment.end,
      actions: [
        ElevatedButton(
          onPressed: _isLoading
              ? null
              : () {
                  Navigator.pop(context);
                },

          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: 0,
            side: const BorderSide(color: Color(0xFFE5E7EB)),
            minimumSize: const Size(90, 42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: _isLoading ? null : _updateExpense,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C63FF),
            foregroundColor: Colors.white,
            minimumSize: const Size(90, 42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,

                  child: CircularProgressIndicator(
                    strokeWidth: 2,

                    color: Colors.white,
                  ),
                )
              : const Text('Save'),
        ),
      ],
    );
  }
}
