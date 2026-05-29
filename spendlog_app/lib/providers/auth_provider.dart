import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_client.dart';
import '../core/auth/token_storage.dart';
import '../repositories/auth_repository.dart';
import '../models/current_user.dart';

/// Provides TokenStorage instance.
final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage();
});

/// Provides ApiClient instance.
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.read(tokenStorageProvider));
});

/// Provides AuthRepository instance.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.read(apiClientProvider),
    ref.read(tokenStorageProvider),
  );
});

/// Global live authentication state.
final authStateProvider = StateProvider<bool>((ref) {
  return false;
});

/// Startup auth bootstrap provider.
final authBootstrapProvider = FutureProvider<void>((ref) async {
  final token = await ref.read(authRepositoryProvider).getToken();

  ref.read(authStateProvider.notifier).state =
      token != null && token.isNotEmpty;
});

/// Provides current authenticated user.
final currentUserProvider = FutureProvider<CurrentUser?>((ref) async {
  return ref.read(authRepositoryProvider).getCurrentUser();
});
