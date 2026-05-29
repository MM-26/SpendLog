import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'screens/history/archive_detail_screen.dart';
import 'screens/history/history_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/login/login_screen.dart';
import 'screens/register/register_screen.dart';

/// Root Flutter application widget.
class SpendLogApp extends ConsumerWidget {
  const SpendLogApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bootstrapAsync = ref.watch(authBootstrapProvider);

    final isAuthenticated = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'SpendLog',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: bootstrapAsync.when(
        data: (_) {
          if (isAuthenticated) {
            return const HomeScreen();
          }

          return const LoginScreen();
        },

        loading: () {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        },

        error: (_, _) {
          return const LoginScreen();
        },
      ),

      routes: {
        '/login': (context) => const LoginScreen(),

        '/register': (context) => const RegisterScreen(),

        '/home': (context) => const HomeScreen(),

        '/history': (context) => const HistoryScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/archive-detail') {
          final args = settings.arguments as Map<String, dynamic>;

          return MaterialPageRoute(
            builder: (context) => ArchiveDetailScreen(
              year: args['year'] as int,

              month: args['month'] as int,
            ),
          );
        }

        return null;
      },
    );
  }
}
