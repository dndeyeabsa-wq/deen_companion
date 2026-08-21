// lib/services/connectivity/connectivity_service.dart
import 'dart:io';
import 'dart:async'; // <-- AJOUTER CET IMPORT POUR TimeoutException
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  final Connectivity _connectivity = Connectivity();

  // Vérifier si Internet est disponible
  Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      // Pas de connexion Internet
      return false;
    } on TimeoutException catch (_) {
      // Timeout - pas de réponse
      return false;
    } catch (_) {
      // Autre erreur
      return false;
    }
  }

  // Stream pour les changements de connexion
  Stream<bool> get connectivityStream {
    return _connectivity.onConnectivityChanged.map((results) {
      return results.isNotEmpty && results.first != ConnectivityResult.none;
    });
  }

  // Vérification rapide de la connexion
  Future<bool> isConnected() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.isNotEmpty && results.first != ConnectivityResult.none;
    } catch (_) {
      return false;
    }
  }

  // Vérification complète (connexion réseau + Internet)
  Future<bool> isConnectedToInternet() async {
    if (!await isConnected()) {
      return false;
    }
    return await hasInternet();
  }
}