// lib/services/quran_api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class QuranApiService {
  static const String baseUrl = "https://api.alquran.cloud/v1";

  static Future<List<dynamic>> getSurahList() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/surah"),
        headers: {"Accept": "application/json"},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData["code"] == 200) {
          return jsonData["data"];
        }
      }
      return [];
    } catch (e) {
      print("Erreur getSurahList : $e");
      return [];
    }
  }

  static Future<Map<String, dynamic>?> getSurah(int number) async {
    try {
      // Récupérer l'arabe, le français ET la translittération
      final response = await http.get(
        Uri.parse(
          "$baseUrl/surah/$number/editions/quran-uthmani,fr.hamidullah,en.transliteration",
        ),
        headers: {"Accept": "application/json"},
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        return null;
      }

      final jsonData = json.decode(response.body);

      if (jsonData["code"] != 200) {
        return null;
      }

      final arabic = jsonData["data"][0];
      final french = jsonData["data"][1];
      final transliteration = jsonData["data"][2]; // <-- AJOUTÉ

      List<dynamic> arabicAyahs = arabic["ayahs"];
      List<dynamic> frenchAyahs = french["ayahs"];
      List<dynamic> translitAyahs = transliteration["ayahs"];

      List<Map<String, dynamic>> verses = [];

      for (int i = 0; i < arabicAyahs.length; i++) {
        verses.add({
          "numberInSurah": arabicAyahs[i]["numberInSurah"],
          "text": arabicAyahs[i]["text"],
          "translation": frenchAyahs[i]["text"],
          "transliteration": translitAyahs[i]["text"], // <-- AJOUTÉ
        });
      }

      return {
        "number": arabic["number"],
        "name": arabic["name"],
        "englishName": arabic["englishName"],
        "revelationType": arabic["revelationType"],
        "numberOfAyahs": arabic["numberOfAyahs"],
        "ayahs": verses,
      };
    } catch (e) {
      print("Erreur getSurah $number : $e");
      return null;
    }
  }
}