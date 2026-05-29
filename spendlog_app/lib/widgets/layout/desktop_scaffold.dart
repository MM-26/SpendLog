import 'package:flutter/material.dart';

/// Shared desktop scaffold layout.
class DesktopScaffold extends StatelessWidget {
  final Widget sidebar;

  final Widget child;

  const DesktopScaffold({
    super.key,
    required this.sidebar,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      body: SafeArea(
        child: Row(
          children: [
            sidebar,

            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
