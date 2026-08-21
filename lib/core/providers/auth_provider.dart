// lib/core/providers/auth_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../services/auth/auth_service.dart';

// Provider simple pour le service
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

// Provider pour l'utilisateur actuel
final currentUserProvider = StateProvider<User?>((ref) {
  return null;
});

// Provider pour savoir si connecté
final isLoggedInProvider = StateProvider<bool>((ref) {
  return false;
});