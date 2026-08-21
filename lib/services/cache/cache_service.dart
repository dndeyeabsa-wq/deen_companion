// lib/services/cache/cache_service.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CacheService {
  static final CacheService _instance = CacheService._internal();
  factory CacheService() => _instance;
  CacheService._internal();

  // Clés pour les différents types de données
  static const String _quranCacheKey = 'quran_cache';
  static const String _hadithCacheKey = 'hadith_cache';
  static const String _salawatCacheKey = 'salawat_cache';
  static const String _quranListCacheKey = 'quran_list_cache';
  static const String _hadithListCacheKey = 'hadith_list_cache';
  static const String _salawatListCacheKey = 'salawat_list_cache';

  // ============================================================
  // SAUVEGARDER EN CACHE (Générique)
  // ============================================================
  Future<void> saveData(String key, dynamic data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = jsonEncode(data);
      await prefs.setString(key, jsonString);
      print('💾 Cache sauvegardé: $key');
    } catch (e) {
      print('❌ Erreur sauvegarde cache: $e');
    }
  }

  // ============================================================
  // CHARGER DEPUIS LE CACHE (Générique)
  // ============================================================
  Future<dynamic> loadData(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString(key);
      if (jsonString == null) {
        print('❌ Cache vide: $key');
        return null;
      }
      print('✅ Cache chargé: $key');
      return jsonDecode(jsonString);
    } catch (e) {
      print('❌ Erreur chargement cache: $e');
      return null;
    }
  }

  // ============================================================
  // SAUVEGARDER LE CORAN
  // ============================================================
  Future<void> saveQuranData(Map<String, dynamic> data) async {
    await saveData(_quranCacheKey, data);
  }

  Future<void> saveQuranList(List<dynamic> data) async {
    await saveData(_quranListCacheKey, data);
  }

  // ============================================================
  // CHARGER LE CORAN
  // ============================================================
  Future<Map<String, dynamic>?> loadQuranData() async {
    final data = await loadData(_quranCacheKey);
    return data != null ? Map<String, dynamic>.from(data) : null;
  }

  Future<List<dynamic>?> loadQuranList() async {
    final data = await loadData(_quranListCacheKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  // ============================================================
  // SAUVEGARDER LES HADITHS
  // ============================================================
  Future<void> saveHadithData(List<dynamic> data) async {
    await saveData(_hadithCacheKey, data);
  }

  Future<void> saveHadithList(List<dynamic> data) async {
    await saveData(_hadithListCacheKey, data);
  }

  // ============================================================
  // CHARGER LES HADITHS
  // ============================================================
  Future<List<dynamic>?> loadHadithData() async {
    final data = await loadData(_hadithCacheKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  Future<List<dynamic>?> loadHadithList() async {
    final data = await loadData(_hadithListCacheKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  // ============================================================
  // SAUVEGARDER LES SALAWAT
  // ============================================================
  Future<void> saveSalawatData(List<dynamic> data) async {
    await saveData(_salawatCacheKey, data);
  }

  Future<void> saveSalawatList(List<dynamic> data) async {
    await saveData(_salawatListCacheKey, data);
  }

  // ============================================================
  // CHARGER LES SALAWAT
  // ============================================================
  Future<List<dynamic>?> loadSalawatData() async {
    final data = await loadData(_salawatCacheKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  Future<List<dynamic>?> loadSalawatList() async {
    final data = await loadData(_salawatListCacheKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  // ============================================================
  // VÉRIFIER SI UNE CLÉ EXISTE
  // ============================================================
  Future<bool> hasCache(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.containsKey(key);
    } catch (e) {
      return false;
    }
  }

  Future<bool> hasQuranCache() async => await hasCache(_quranCacheKey);
  Future<bool> hasHadithCache() async => await hasCache(_hadithCacheKey);
  Future<bool> hasSalawatCache() async => await hasCache(_salawatCacheKey);

  // ============================================================
  // VIDER LE CACHE
  // ============================================================
  Future<void> clearAllCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_quranCacheKey);
      await prefs.remove(_hadithCacheKey);
      await prefs.remove(_salawatCacheKey);
      await prefs.remove(_quranListCacheKey);
      await prefs.remove(_hadithListCacheKey);
      await prefs.remove(_salawatListCacheKey);
      print('🗑️ Cache vidé');
    } catch (e) {
      print('❌ Erreur vidage cache: $e');
    }
  }

  // ============================================================
  // VIDER UNE CLÉ SPÉCIFIQUE
  // ============================================================
  Future<void> clearData(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(key);
      print('🗑️ Cache vidé pour: $key');
    } catch (e) {
      print('❌ Erreur vidage cache: $e');
    }
  }

  // ============================================================
  // OBTENIR LA TAILLE DU CACHE
  // ============================================================
  Future<int> getCacheSize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int size = 0;
      final keys = [
        _quranCacheKey,
        _hadithCacheKey,
        _salawatCacheKey,
        _quranListCacheKey,
        _hadithListCacheKey,
        _salawatListCacheKey,
      ];
      for (var key in keys) {
        final String? value = prefs.getString(key);
        if (value != null) {
          size += value.length;
        }
      }
      return size;
    } catch (e) {
      return 0;
    }
  }

  // ============================================================
  // SAUVEGARDER N'IMPORTE QUELLE DONNÉE AVEC DATE
  // ============================================================
  Future<void> saveDataWithTimestamp(String key, dynamic data) async {
    final dataWithTimestamp = {
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    };
    await saveData('${key}_with_timestamp', dataWithTimestamp);
  }

  // ============================================================
  // CHARGER AVEC VÉRIFICATION DE DATE
  // ============================================================
  Future<dynamic> loadDataWithExpiry(String key, {Duration maxAge = const Duration(hours: 24)}) async {
    final data = await loadData('${key}_with_timestamp');
    if (data == null) return null;
    
    final timestamp = DateTime.parse(data['timestamp']);
    final age = DateTime.now().difference(timestamp);
    
    if (age > maxAge) {
      print('⏰ Cache expiré: $key (${age.inHours}h)');
      return null;
    }
    
    return data['data'];
  }
}

// ============================================================
// EXTENSION POUR FACILITER L'UTILISATION
// ============================================================
extension CacheServiceExtension on CacheService {
  // Méthode pour sauvegarder des données de statistiques
  Future<void> saveStats(Map<String, dynamic> stats) async {
    await saveData('user_stats', stats);
  }

  Future<Map<String, dynamic>?> loadStats() async {
    final data = await loadData('user_stats');
    return data != null ? Map<String, dynamic>.from(data) : null;
  }

  // Méthode pour sauvegarder les préférences utilisateur
  Future<void> saveUserPreferences(Map<String, dynamic> prefs) async {
    await saveData('user_preferences', prefs);
  }

  Future<Map<String, dynamic>?> loadUserPreferences() async {
    final data = await loadData('user_preferences');
    return data != null ? Map<String, dynamic>.from(data) : null;
  }
}