// lib/core/providers/auth_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../services/auth/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authStateProvider = StateProvider<User?>((ref) {
  final auth = ref.watch(authServiceProvider);
  return auth.currentUser;
});

final authLoadingProvider = StateProvider<bool>((ref) => false);

final isLoggedInProvider = FutureProvider<bool>((ref) async {
  final auth = ref.watch(authServiceProvider);
  return await auth.checkAuth();
});

final currentUserProvider = FutureProvider<User?>((ref) async {
  final auth = ref.watch(authServiceProvider);
  await auth.initialize();
  return auth.currentUser;
});