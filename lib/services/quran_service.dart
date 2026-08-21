// lib/services/quran_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'quran_api_service.dart';

class SurahInfo {
  final int id;
  final String nameArabic;
  final String nameFrench;
  final String revelationPlace;
  final int verseCount;

  SurahInfo({
    required this.id,
    required this.nameArabic,
    required this.nameFrench,
    required this.revelationPlace,
    required this.verseCount,
  });

  factory SurahInfo.fromApi(Map<String, dynamic> json) {
    return SurahInfo(
      id: json['number'],
      nameArabic: json['name'],
      nameFrench: json['englishName'] ?? 'Sourate ${json['number']}',
      revelationPlace: json['revelationType'] == 'Meccan' ? 'Mecquoise' : 'Médinoise',
      verseCount: json['numberOfAyahs'],
    );
  }
}

class VerseInfo {
  final int number;
  final String arabic;
  final String french;
  final String? transliteration; // <-- AJOUTÉ
  final String? audioUrl;

  VerseInfo({
    required this.number,
    required this.arabic,
    required this.french,
    this.transliteration, // <-- AJOUTÉ
    this.audioUrl,
  });

  factory VerseInfo.fromApi(Map<String, dynamic> json) {
    return VerseInfo(
      number: json['numberInSurah'],
      arabic: json['text'] ?? '',
      french: json['translation'] ?? 'Traduction non disponible',
      transliteration: json['transliteration'], // <-- AJOUTÉ
      audioUrl: null,
    );
  }
}

class QuranService {
  static final Map<int, Map<String, dynamic>> _surahCache = {};
  static List<SurahInfo>? _surahListCache;
  static bool _isLoading = false;

  static Future<List<SurahInfo>> getSurahList({bool forceRefresh = false}) async {
    if (!forceRefresh && _surahListCache != null) {
      return _surahListCache!;
    }

    if (_isLoading) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (_surahListCache != null) {
        return _surahListCache!;
      }
      return [];
    }

    _isLoading = true;
    try {
      final data = await QuranApiService.getSurahList();
      
      if (data.isEmpty) {
        _isLoading = false;
        return [];
      }
      
      final list = data.map((s) => SurahInfo.fromApi(s)).toList();
      _surahListCache = list;
      _isLoading = false;
      return list;
    } catch (e) {
      print('Erreur getSurahList: $e');
      _isLoading = false;
      return [];
    }
  }

  static Future<Map<String, dynamic>?> getSurah(int number, {bool forceRefresh = false}) async {
    if (!forceRefresh && _surahCache.containsKey(number)) {
      return _surahCache[number];
    }

    try {
      final data = await QuranApiService.getSurah(number);
      if (data != null) {
        _surahCache[number] = data;
        return data;
      }
      return null;
    } catch (e) {
      print('Erreur getSurah $number: $e');
      return null;
    }
  }

  static Future<List<VerseInfo>> getVerses(int surahNumber, {bool forceRefresh = false}) async {
    final data = await getSurah(surahNumber, forceRefresh: forceRefresh);
    if (data == null) return [];

    final verses = data['ayahs'] as List<dynamic>? ?? [];
    return verses.map((v) => VerseInfo.fromApi(v)).toList();
  }

  static void clearCache() {
    _surahCache.clear();
    _surahListCache = null;
    _isLoading = false;
  }

  static int getCacheSize() => _surahCache.length;
}