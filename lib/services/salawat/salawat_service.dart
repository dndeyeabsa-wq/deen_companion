// lib/services/salawat/salawat_service.dart
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

class Salawat {
  final int id;
  final String arabic;
  final String transliteration;
  final String french;
  final String translation;
  final String explanation;
  final String category;
  final List<String> keywords;
  final String? audioUrl;

  Salawat({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.french,
    required this.translation,
    required this.explanation,
    required this.category,
    required this.keywords,
    this.audioUrl,
  });

  factory Salawat.fromJson(Map<String, dynamic> json) {
    return Salawat(
      id: json['id'] ?? 0,
      arabic: json['arabic'] ?? '',
      transliteration: json['transliteration'] ?? '',
      french: json['french'] ?? '',
      translation: json['translation'] ?? '',
      explanation: json['explanation'] ?? '',
      category: json['category'] ?? 'Général',
      keywords: List<String>.from(json['keywords'] ?? []),
      audioUrl: json['audioUrl'],
    );
  }
}

class SalawatService {
  static List<Salawat> _salawat = [];
  static bool _isLoaded = false;
  
  // Audio player
  static final AudioPlayer _audioPlayer = AudioPlayer();

  static Future<List<Salawat>> getSalawat() async {
    if (_isLoaded && _salawat.isNotEmpty) {
      return _salawat;
    }

    try {
      final String response = await rootBundle.loadString('assets/data/salawat.json');
      final List<dynamic> data = json.decode(response);
      _salawat = data.map((json) => Salawat.fromJson(json)).toList();
      _isLoaded = true;
      return _salawat;
    } catch (e) {
      _salawat = _getDefaultSalawat();
      _isLoaded = true;
      return _salawat;
    }
  }

  static List<String> getCategories() {
    final categories = _salawat.map((s) => s.category).toSet().toList();
    return ['Tous', ...categories];
  }

  static List<Salawat> filterByCategory(String category) {
    if (category == 'Tous') return _salawat;
    return _salawat.where((s) => s.category == category).toList();
  }

  static List<Salawat> searchSalawat(String query) {
    if (query.isEmpty) return _salawat;
    
    final lowerQuery = query.toLowerCase();
    return _salawat.where((s) {
      return s.french.toLowerCase().contains(lowerQuery) ||
             s.arabic.contains(query) ||
             s.explanation.toLowerCase().contains(lowerQuery) ||
             s.keywords.any((k) => k.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  static Future<void> playAudio(String url) async {
    try {
      await _audioPlayer.setUrl(url);
      await _audioPlayer.play();
    } catch (e) {
      print('Erreur de lecture audio: $e');
    }
  }

  static Future<void> stopAudio() async {
    await _audioPlayer.stop();
  }

  static void dispose() {
    _audioPlayer.dispose();
  }

  static List<Salawat> _getDefaultSalawat() {
    return [
      // Salawat Ibrahimiyya
      Salawat(
        id: 1,
        arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ',
        transliteration: 'Allāhumma ṣalli ʿalā Muḥammadin wa ʿalā āli Muḥammad',
        french: 'Ô Allah, envoie Ta bénédiction sur Muhammad et sur la famille de Muhammad',
        translation: 'Ô Allah, accorde Ta grâce à Muhammad et à la famille de Muhammad',
        explanation: 'C\'est la Salawat Ibrahimiyya, la plus complète et celle qui est récitée lors des prières.',
        category: 'Principales',
        keywords: ['ibrahimiyya', 'tashahhud', 'principale'],
        audioUrl: null,
      ),
      Salawat(
        id: 2,
        arabic: 'صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ',
        transliteration: 'Ṣallā llāhu ʿalayhi wa sallam',
        french: 'Qu\'Allah le bénisse et lui accorde la paix',
        translation: 'Que la paix et les bénédictions d\'Allah soient sur lui',
        explanation: 'La formule la plus courte et la plus utilisée pour bénir le Prophète.',
        category: 'Quotidiennes',
        keywords: ['courte', 'bénédiction', 'paix'],
        audioUrl: null,
      ),
      Salawat(
        id: 3,
        arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ',
        transliteration: 'Allāhumma ṣalli ʿalā Muḥammadin wa ʿalā āli Muḥammadin kamā ṣallayta ʿalā Ibrāhīm',
        french: 'Ô Allah, bénis Muhammad comme Tu as béni Ibrahim',
        translation: 'Ô Allah, accorde Ta grâce à Muhammad comme Tu l\'as accordée à Ibrahim',
        explanation: 'La Salawat complète du Tashahhud, récitée à la fin de chaque prière.',
        category: 'Principales',
        keywords: ['tashahhud', 'ibrahim', 'prière'],
        audioUrl: null,
      ),
      Salawat(
        id: 4,
        arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى أَهْلِ بَيْتِهِ',
        transliteration: 'Allāhumma ṣalli ʿalā Muḥammadin wa ʿalā ahli baytih',
        french: 'Ô Allah, bénis Muhammad et sa famille',
        translation: 'Ô Allah, accorde Ta grâce à Muhammad et aux membres de sa famille',
        explanation: 'Une formule qui met l\'accent sur la famille du Prophète.',
        category: 'Famille',
        keywords: ['famille', 'ahl al-bayt', 'bénédiction'],
        audioUrl: null,
      ),
      Salawat(
        id: 5,
        arabic: 'سَلَامٌ عَلَيْكَ يَا رَسُولَ اللَّهِ',
        transliteration: 'Salāmun ʿalayka yā Rasūla llāh',
        french: 'Que la paix soit sur toi, ô Messager d\'Allah',
        translation: 'La paix soit sur toi, ô Messager d\'Allah',
        explanation: 'Une Salawat de salutation directe au Prophète.',
        category: 'Salutations',
        keywords: ['salutation', 'paix', 'messager'],
        audioUrl: null,
      ),
      Salawat(
        id: 6,
        arabic: 'اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى مُحَمَّدٍ',
        transliteration: 'Allāhumma ṣalli wa sallim ʿalā Muḥammad',
        french: 'Ô Allah, bénis et accorde la paix à Muhammad',
        translation: 'Ô Allah, accorde Ta grâce et Ta paix à Muhammad',
        explanation: 'Une formule complète avec bénédiction et paix.',
        category: 'Quotidiennes',
        keywords: ['paix', 'bénédiction', 'complete'],
        audioUrl: null,
      ),
      Salawat(
        id: 7,
        arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى أَزْوَاجِهِ وَذُرِّيَّتِهِ',
        transliteration: 'Allāhumma ṣalli ʿalā Muḥammadin wa ʿalā azwājihi wa dhurriyyatih',
        french: 'Ô Allah, bénis Muhammad, ses épouses et sa descendance',
        translation: 'Ô Allah, accorde Ta grâce à Muhammad, ses épouses et sa descendance',
        explanation: 'Une Salawat qui inclut la famille élargie du Prophète.',
        category: 'Famille',
        keywords: ['épouses', 'descendance', 'famille'],
        audioUrl: null,
      ),
      Salawat(
        id: 8,
        arabic: 'صَلَوَاتُ اللَّهِ وَسَلَامُهُ عَلَى مُحَمَّدٍ',
        transliteration: 'Ṣalawātu llāhi wa salāmuhu ʿalā Muḥammad',
        french: 'Les bénédictions et la paix d\'Allah soient sur Muhammad',
        translation: 'Que les bénédictions et la paix d\'Allah soient sur Muhammad',
        explanation: 'Une formule qui utilise le pluriel pour les bénédictions.',
        category: 'Quotidiennes',
        keywords: ['bénédictions', 'paix', 'multipliées'],
        audioUrl: null,
      ),
      Salawat(
        id: 9,
        arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ عَبْدِكَ وَرَسُولِكَ',
        transliteration: 'Allāhumma ṣalli ʿalā Muḥammadin ʿabdika wa rasūlik',
        french: 'Ô Allah, bénis Muhammad, Ton serviteur et Ton messager',
        translation: 'Ô Allah, accorde Ta grâce à Muhammad, Ton serviteur et Ton messager',
        explanation: 'Une Salawat qui rappelle le statut de serviteur du Prophète.',
        category: 'Principales',
        keywords: ['serviteur', 'messager', 'statut'],
        audioUrl: null,
      ),
      Salawat(
        id: 10,
        arabic: 'رَبِّ صَلِّ عَلَى مُحَمَّدٍ وَ آلِ مُحَمَّدٍ',
        transliteration: 'Rabbī ṣalli ʿalā Muḥammadin wa āli Muḥammad',
        french: 'Seigneur, bénis Muhammad et la famille de Muhammad',
        translation: 'Seigneur, accorde Ta grâce à Muhammad et à la famille de Muhammad',
        explanation: 'Une formule courte avec l\'appel "Rabbī" (Seigneur).',
        category: 'Quotidiennes',
        keywords: ['seigneur', 'court', 'familier'],
        audioUrl: null,
      ),
      // Formules pour le vendredi
      Salawat(
        id: 11,
        arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ',
        transliteration: 'Allāhumma ṣalli ʿalā Muḥammadin wa ʿalā āli Muḥammadin kamā ṣallayta ʿalā Ibrāhīma wa ʿalā āli Ibrāhīm',
        french: 'Ô Allah, bénis Muhammad comme Tu as béni Ibrahim et la famille d\'Ibrahim',
        translation: 'Ô Allah, accorde Ta grâce à Muhammad comme Tu l\'as accordée à Ibrahim',
        explanation: 'La Salawat complète récitée lors du vendredi.',
        category: 'Vendredi',
        keywords: ['vendredi', 'ibrahim', 'complète'],
        audioUrl: null,
      ),
      Salawat(
        id: 12,
        arabic: 'أَكْثِرُوا الصَّلَاةَ عَلَيَّ يَوْمَ الْجُمُعَةِ',
        transliteration: 'Akthirū ṣ-ṣalāta ʿalayya yawma l-jumuʿah',
        french: 'Multipliez les prières sur moi le jour du vendredi',
        translation: 'Multipliez les bénédictions sur moi le vendredi',
        explanation: 'Une recommandation spéciale pour le vendredi.',
        category: 'Vendredi',
        keywords: ['vendredi', 'multiplier', 'recommandation'],
        audioUrl: null,
      ),

      Salawat(
      id: 13,
      arabic: 'اَللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ الْفَاتِحِ لِمَا أُغْلِقَ وَالْخَاتِمِ لِمَا سَبَقَ نَاصِرِ الْحَقِّ بِالْحَقِّ وَالْهَادِي إِلَى صِرَاطِكَ الْمُسْتَقِيمِ صَلَّى اللَّهُ عَلَيْهِ وَعَلَى آلِهِ وَأَصْحَابِهِ حَقَّ قَدْرِهِ وَمِقْدَارِهِ الْعَظِيمِ',
      transliteration: 'Allāhumma ṣalli ʿalā sayyidinā Muḥammadin al-Fātiḥi limā ughliqa wal-khātimi limā sabaqa nāṣiri l-ḥaqqi bi-l-ḥaqqi wal-hādī ilā ṣirāṭika l-mustaqīm, ṣallā Llāhu ʿalayhi wa ʿalā ālihi wa aṣḥābihi ḥaqqa qadrihi wa miqdārihi l-ʿaẓīm',
      french: 'Ô Allah, prie sur notre maître Muhammad, l\'ouvreur de ce qui était fermé, le sceau de ce qui a précédé, le soutien de la vérité par la vérité, le guide vers Ton chemin droit. Qu\'Allah le bénisse, ainsi que sa famille et ses compagnons, selon la grandeur de son rang et de sa valeur immense.',
      translation: 'Ô Allah, accorde Tes bénédictions à notre maître Muhammad qui ouvre ce qui est fermé, scelle ce qui a précédé, soutient la vérité par la vérité et guide vers Ton droit chemin. Qu\'Allah le bénisse, sa famille et ses compagnons selon la grandeur de son rang.',
      explanation: 'Cette Salawat est réputée pour ses immenses bienfaits et son efficacité. Elle contient les attributs prophétiques : al-Fatih (l\'Ouvreur), al-Khatim (le Sceau), Nasir al-Haqq (le Soutien de la Vérité) et al-Hadi (le Guide).',
      category: 'Principales',
      keywords: ['fatih', 'ouverture', 'protection', 'bénédictions'],
      audioUrl: null,
    ),
    Salawat(
      id: 14,
      arabic: 'اللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ الْفَاتِحِ لِمَا أُغْلِقَ',
      transliteration: 'Allāhumma ṣalli ʿalā sayyidinā Muḥammadin al-Fātiḥi limā ughliqa',
      french: 'Ô Allah, prie sur notre maître Muhammad, l\'ouvreur de ce qui était fermé',
      translation: 'Ô Allah, accorde Tes bénédictions à notre maître Muhammad qui ouvre ce qui est fermé',
      explanation: 'Une version courte de la Salat al-Fatihi, idéale pour une récitation rapide.',
      category: 'Quotidiennes',
      keywords: ['fatih', 'ouverture', 'court'],
      audioUrl: null,
    ),
    Salawat(
      id: 15,
      arabic: 'اَللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ وَآلِهِ وَصَحْبِهِ الْفَاتِحِ لِمَا أُغْلِقَ وَالْخَاتِمِ لِمَا سَبَقَ',
      transliteration: 'Allāhumma ṣalli ʿalā sayyidinā Muḥammadin wa ālihi wa ṣaḥbihi al-Fātiḥi limā ughliqa wal-khātimi limā sabaqa',
      french: 'Ô Allah, prie sur notre maître Muhammad, sa famille et ses compagnons, l\'ouvreur de ce qui était fermé et le sceau de ce qui a précédé',
      translation: 'Ô Allah, accorde Tes bénédictions à notre maître Muhammad, sa famille et ses compagnons, celui qui ouvre ce qui est fermé et scelle ce qui a précédé',
      explanation: 'Une version de la Salat al-Fatihi incluant la famille et les compagnons du Prophète.',
      category: 'Famille',
      keywords: ['fatih', 'famille', 'compagnons'],
      audioUrl: null,
    ),
    ];
  }
}