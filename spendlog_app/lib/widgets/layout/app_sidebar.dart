import 'package:flutter/material.dart';

/// Shared application sidebar.
class AppSidebar extends StatelessWidget {
  final String username;
  final int selectedIndex;
  final VoidCallback onDashboardTap;
  final VoidCallback onArchiveTap;
  final VoidCallback onAddExpenseTap;
  final VoidCallback onLogoutTap;

  const AppSidebar({
    super.key,
    required this.username,
    required this.selectedIndex,
    required this.onDashboardTap,
    required this.onArchiveTap,
    required this.onAddExpenseTap,
    required this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,

      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),

      decoration: const BoxDecoration(
        color: Colors.white,

        border: Border(right: BorderSide(color: Color(0xFFF0F1F5))),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Padding(
            padding: EdgeInsets.only(left: 6),

            child: Text(
              'SpendLog',

              style: TextStyle(
                fontSize: 24,

                fontWeight: FontWeight.bold,

                color: Color(0xFF6C63FF),
              ),
            ),
          ),

          const SizedBox(height: 34),

          _SidebarButton(
            title: 'Dashboard',

            icon: Icons.dashboard_outlined,

            selected: selectedIndex == 0,

            onTap: onDashboardTap,
          ),

          const SizedBox(height: 6),

          _SidebarButton(
            title: 'Add Expense',

            icon: Icons.add_circle_outline,

            selected: selectedIndex == 1,

            onTap: onAddExpenseTap,
          ),

          const SizedBox(height: 6),

          _SidebarButton(
            title: 'Archive',

            icon: Icons.history,

            selected: selectedIndex == 2,

            onTap: onArchiveTap,
          ),

          const Spacer(),

          Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

            decoration: BoxDecoration(
              color: const Color(0xFFF6F7FB),

              borderRadius: BorderRadius.circular(14),
            ),

            child: Text(
              username,

              style: const TextStyle(
                fontWeight: FontWeight.w600,

                fontSize: 14,

                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 12),

          InkWell(
            borderRadius: BorderRadius.circular(12),

            onTap: onLogoutTap,

            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),

              child: Row(
                children: [
                  Icon(Icons.logout, color: Color(0xFFFF5A5F), size: 20),

                  SizedBox(width: 12),

                  Text(
                    'Logout',

                    style: TextStyle(
                      color: Color(0xFFFF5A5F),

                      fontWeight: FontWeight.w600,

                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarButton extends StatelessWidget {
  final String title;

  final IconData icon;

  final bool selected;

  final VoidCallback onTap;

  const _SidebarButton({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFF6C63FF) : Colors.transparent,

      borderRadius: BorderRadius.circular(14),

      child: InkWell(
        borderRadius: BorderRadius.circular(14),

        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

          child: Row(
            children: [
              Icon(
                icon,

                size: 22,

                color: selected ? Colors.white : Colors.black87,
              ),

              const SizedBox(width: 14),

              Text(
                title,

                style: TextStyle(
                  color: selected ? Colors.white : Colors.black87,

                  fontWeight: FontWeight.w600,

                  fontSize: 14.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
