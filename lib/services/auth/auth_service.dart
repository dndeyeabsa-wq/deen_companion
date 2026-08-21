// lib/services/auth/auth_service.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math';

class User {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime lastLogin;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.createdAt,
    required this.lastLogin,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'photoUrl': photoUrl,
    'createdAt': createdAt.toIso8601String(),
    'lastLogin': lastLogin.toIso8601String(),
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    photoUrl: json['photoUrl'],
    createdAt: DateTime.parse(json['createdAt']),
    lastLogin: DateTime.parse(json['lastLogin']),
  );

  // Copie avec modifications
  User copyWith({
    String? name,
    String? email,
    String? photoUrl,
    DateTime? lastLogin,
  }) {
    return User(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }
}

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Clés SharedPreferences
  static const String _userKey = 'auth_user';
  static const String _tokenKey = 'auth_token';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _usersKey = 'registered_users'; // Pour stocker tous les utilisateurs

  User? _currentUser;
  String? _token;
  bool _isLoggedIn = false;

  // Getters
  User? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;

  // ============================================================
  // INITIALISATION - CHARGER L'UTILISATEUR AU DÉMARRAGE
  // ============================================================
  Future<void> initialize() async {
    await _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    
    _isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
    _token = prefs.getString(_tokenKey);
    
    final userData = prefs.getString(_userKey);
    if (userData != null) {
      try {
        _currentUser = User.fromJson(jsonDecode(userData));
      } catch (e) {
        _currentUser = null;
        _isLoggedIn = false;
      }
    }
  }

  // ============================================================
  // INSCRIPTION
  // ============================================================
  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
    String? photoUrl,
  }) async {
    // Validation
    if (name.isEmpty) return AuthResult.error('Le nom est requis');
    if (email.isEmpty) return AuthResult.error('L\'email est requis');
    if (!_isValidEmail(email)) return AuthResult.error('Email invalide');
    if (password.isEmpty) return AuthResult.error('Le mot de passe est requis');
    if (password.length < 6) return AuthResult.error('Le mot de passe doit contenir au moins 6 caractères');

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Vérifier si l'utilisateur existe déjà
      final usersJson = prefs.getString(_usersKey);
      Map<String, dynamic> users = {};
      if (usersJson != null) {
        users = Map<String, dynamic>.from(jsonDecode(usersJson));
      }

      // Vérifier si l'email est déjà utilisé
      if (users.containsKey(email)) {
        return AuthResult.error('Cet email est déjà utilisé');
      }

      // Créer le nouvel utilisateur
      final userId = DateTime.now().millisecondsSinceEpoch.toString();
      final newUser = User(
        id: userId,
        name: name,
        email: email,
        photoUrl: photoUrl,
        createdAt: DateTime.now(),
        lastLogin: DateTime.now(),
      );

      // Stocker l'utilisateur
      users[email] = {
        'id': userId,
        'name': name,
        'email': email,
        'photoUrl': photoUrl,
        'password': password, // Dans une vraie app, utilisez un hash !
        'createdAt': DateTime.now().toIso8601String(),
        'lastLogin': DateTime.now().toIso8601String(),
      };

      await prefs.setString(_usersKey, jsonEncode(users));
      
      // Connecter automatiquement
      return await _loginUser(newUser);
    } catch (e) {
      return AuthResult.error('Erreur lors de l\'inscription: $e');
    }
  }

  // ============================================================
  // CONNEXION
  // ============================================================
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    // Validation
    if (email.isEmpty) return AuthResult.error('L\'email est requis');
    if (password.isEmpty) return AuthResult.error('Le mot de passe est requis');

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Récupérer les utilisateurs
      final usersJson = prefs.getString(_usersKey);
      if (usersJson == null) {
        return AuthResult.error('Aucun compte trouvé');
      }

      final users = Map<String, dynamic>.from(jsonDecode(usersJson));

      // Vérifier si l'utilisateur existe
      if (!users.containsKey(email)) {
        return AuthResult.error('Email ou mot de passe incorrect');
      }

      final userData = users[email];
      
      // Vérifier le mot de passe
      if (userData['password'] != password) {
        return AuthResult.error('Email ou mot de passe incorrect');
      }

      // Mettre à jour la dernière connexion
      userData['lastLogin'] = DateTime.now().toIso8601String();
      users[email] = userData;
      await prefs.setString(_usersKey, jsonEncode(users));

      // Créer l'utilisateur connecté
      final user = User(
        id: userData['id'],
        name: userData['name'],
        email: userData['email'],
        photoUrl: userData['photoUrl'],
        createdAt: DateTime.parse(userData['createdAt']),
        lastLogin: DateTime.parse(userData['lastLogin']),
      );

      return await _loginUser(user);
    } catch (e) {
      return AuthResult.error('Erreur lors de la connexion: $e');
    }
  }

  // ============================================================
  // CONNEXION UTILISATEUR (INTERNE)
  // ============================================================
  Future<AuthResult> _loginUser(User user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      _currentUser = user;
      _isLoggedIn = true;
      _token = _generateToken();

      await prefs.setBool(_isLoggedInKey, true);
      await prefs.setString(_tokenKey, _token!);
      await prefs.setString(_userKey, jsonEncode(user.toJson()));

      return AuthResult.success(user);
    } catch (e) {
      return AuthResult.error('Erreur lors de la connexion: $e');
    }
  }

  // ============================================================
  // DÉCONNEXION
  // ============================================================
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    
    _currentUser = null;
    _isLoggedIn = false;
    _token = null;

    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_tokenKey);
    // Ne pas supprimer l'utilisateur pour pouvoir le récupérer plus tard
  }

  // ============================================================
  // RÉINITIALISATION DU MOT DE PASSE
  // ============================================================
  Future<AuthResult> resetPassword(String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      final usersJson = prefs.getString(_usersKey);
      if (usersJson == null) {
        return AuthResult.error('Aucun compte trouvé');
      }

      final users = Map<String, dynamic>.from(jsonDecode(usersJson));

      if (!users.containsKey(email)) {
        return AuthResult.error('Email non trouvé');
      }

      // Simuler l'envoi d'un email de réinitialisation
      // Dans une vraie app, vous enverriez un email
      return AuthResult.success(null);
    } catch (e) {
      return AuthResult.error('Erreur: $e');
    }
  }

  // ============================================================
  // METTRE À JOUR LE PROFIL
  // ============================================================
  Future<AuthResult> updateProfile({
    String? name,
    String? photoUrl,
  }) async {
    if (_currentUser == null) {
      return AuthResult.error('Utilisateur non connecté');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Mettre à jour l'utilisateur
      final updatedUser = _currentUser!.copyWith(
        name: name,
        photoUrl: photoUrl,
      );

      _currentUser = updatedUser;
      await prefs.setString(_userKey, jsonEncode(updatedUser.toJson()));

      // Mettre à jour dans la liste des utilisateurs
      final usersJson = prefs.getString(_usersKey);
      if (usersJson != null) {
        final users = Map<String, dynamic>.from(jsonDecode(usersJson));
        if (users.containsKey(updatedUser.email)) {
          users[updatedUser.email]['name'] = updatedUser.name;
          users[updatedUser.email]['photoUrl'] = updatedUser.photoUrl;
          await prefs.setString(_usersKey, jsonEncode(users));
        }
      }

      return AuthResult.success(updatedUser);
    } catch (e) {
      return AuthResult.error('Erreur: $e');
    }
  }

  // ============================================================
  // SUPPRIMER LE COMPTE
  // ============================================================
  Future<AuthResult> deleteAccount() async {
    if (_currentUser == null) {
      return AuthResult.error('Utilisateur non connecté');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      
      final usersJson = prefs.getString(_usersKey);
      if (usersJson != null) {
        final users = Map<String, dynamic>.from(jsonDecode(usersJson));
        users.remove(_currentUser!.email);
        await prefs.setString(_usersKey, jsonEncode(users));
      }

      await logout();
      return AuthResult.success(null);
    } catch (e) {
      return AuthResult.error('Erreur: $e');
    }
  }

  // ============================================================
  // UTILITAIRES
  // ============================================================
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  String _generateToken() {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return String.fromCharCodes(
      Iterable.generate(32, (_) => chars.codeUnitAt(random.nextInt(chars.length))),
    );
  }

  // Vérifier si l'utilisateur est connecté
  Future<bool> checkAuth() async {
    await _loadUser();
    return _isLoggedIn;
  }
}

// ============================================================
// RÉSULTAT D'AUTHENTIFICATION
// ============================================================
class AuthResult {
  final bool success;
  final String? error;
  final User? user;

  AuthResult._({required this.success, this.error, this.user});

  factory AuthResult.success(User? user) {
    return AuthResult._(success: true, user: user);
  }

  factory AuthResult.error(String error) {
    return AuthResult._(success: false, error: error);
  }
}