import 'package:flutter/material.dart';

import 'package:intl/intl.dart';

import '../../../core/utils/currency_formatter.dart';

/// Displays a single expense item.
class ExpenseListItem extends StatelessWidget {
  final String description;
  final double amount;
  final DateTime date;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ExpenseListItem({
    super.key,
    required this.description,
    required this.amount,
    required this.date,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd MMM yyyy').format(date);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(26),

        border: Border.all(color: const Color(0xFFF1F2F6)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),

            blurRadius: 24,

            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Stack(
        children: [
          // Ambient top glow
          Positioned(
            top: -30,
            right: -20,

            child: Container(
              width: 100,

              height: 100,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: const Color(0xFF7B61FF).withValues(alpha: 0.04),
              ),
            ),
          ),

          Row(
            children: [
              Container(
                width: 56,
                height: 56,

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF1EEFF), Color(0xFFE5DEFF)],

                    begin: Alignment.topLeft,

                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(18),
                ),

                child: const Icon(
                  Icons.receipt_long_rounded,

                  color: Color(0xFF7B61FF),

                  size: 26,
                ),
              ),

              const SizedBox(width: 18),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      description,

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 16.5,

                        fontWeight: FontWeight.w700,

                        height: 1.2,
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
                          formattedDate,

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

              const SizedBox(width: 14),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Text(
                    CurrencyFormatter.format(amount),
                    style: const TextStyle(
                      color: Color(0xFF16A34A),
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      GestureDetector(
                        onTap: onEdit,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Icon(
                            Icons.edit_rounded,
                            size: 18,
                            color: Colors.black54,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      GestureDetector(
                        onTap: onDelete,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF1F2),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Icon(
                            Icons.delete_rounded,
                            size: 18,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
