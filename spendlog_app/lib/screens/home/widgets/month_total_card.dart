import 'package:flutter/material.dart';

import '../../../core/utils/currency_formatter.dart';

/// Displays total amount for a month.
class MonthTotalCard extends StatelessWidget {
  final double total;

  final String monthYear;

  const MonthTotalCard({
    super.key,
    required this.total,
    required this.monthYear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,

      width: double.infinity,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),

        gradient: const LinearGradient(
          colors: [Color(0xFF5B3DF5), Color(0xFF8B73FF)],

          begin: Alignment.centerLeft,

          end: Alignment.centerRight,
        ),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withValues(alpha: 0.22),

            blurRadius: 30,

            offset: const Offset(0, 12),
          ),
        ],
      ),

      child: Stack(
        children: [
          // Decorative dots
          Positioned(
            right: 170,
            top: 45,

            child: Opacity(
              opacity: 0.16,

              child: Column(
                children: List.generate(
                  5,
                  (row) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),

                    child: Row(
                      children: List.generate(
                        4,
                        (col) => Container(
                          margin: const EdgeInsets.only(right: 8),

                          width: 4,
                          height: 4,

                          decoration: const BoxDecoration(
                            color: Colors.white,

                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Large faded icon
          Positioned(
            right: 28,
            top: 28,

            child: Opacity(
              opacity: 0.12,

              child: Icon(
                Icons.account_balance_wallet_rounded,

                size: 120,

                color: Colors.white,
              ),
            ),
          ),

          // Small sparkles
          const Positioned(
            right: 72,
            top: 36,

            child: Icon(Icons.auto_awesome, color: Colors.white54, size: 18),
          ),

          const Positioned(
            right: 42,
            top: 70,

            child: Icon(Icons.auto_awesome, color: Colors.white38, size: 12),
          ),

          // Main content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Total for $monthYear',

                  style: const TextStyle(
                    color: Colors.white70,

                    fontSize: 18,

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  CurrencyFormatter.format(total),

                  style: const TextStyle(
                    color: Colors.white,

                    fontSize: 46,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                const Text(
                  'Total expenses this month',

                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
