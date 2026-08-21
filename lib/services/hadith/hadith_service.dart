// lib/services/hadith/hadith_service.dart
import 'dart:convert';
import 'package:flutter/services.dart';

class Hadith {
  final int id;
  final String arabic;
  final String? transliteration;
  final String french;
  final String explanation;
  final String source;
  final List<String> keywords;
  final String category;

  Hadith({
    required this.id,
    required this.arabic,
    this.transliteration,
    required this.french,
    required this.explanation,
    required this.source,
    required this.keywords,
    required this.category,
  });

  factory Hadith.fromJson(Map<String, dynamic> json) {
    return Hadith(
      id: json['id'] ?? 0,
      arabic: json['arabic'] ?? '',
      transliteration: json['transliteration'] ?? '',
      french: json['french'] ?? '',
      explanation: json['explanation'] ?? '',
      source: json['source'] ?? 'An-Nawawi',
      keywords: List<String>.from(json['keywords'] ?? []),
      category: json['category'] ?? 'Général',
    );
  }
}

class HadithService {
  static List<Hadith> _hadiths = [];
  static bool _isLoaded = false;

  static Future<List<Hadith>> getHadiths() async {
    if (_isLoaded && _hadiths.isNotEmpty) {
      return _hadiths;
    }

    try {
      final String response = await rootBundle.loadString('assets/data/hadiths_nawawi.json');
      final List<dynamic> data = json.decode(response);
      _hadiths = data.map((json) => Hadith.fromJson(json)).toList();
      _isLoaded = true;
      return _hadiths;
    } catch (e) {
      _hadiths = _getDefaultHadiths();
      _isLoaded = true;
      return _hadiths;
    }
  }

  // ============================================================
  // AJOUTER CETTE MÉTHODE POUR OBTENIR LES CATÉGORIES
  // ============================================================
  static List<String> getCategories() {
    final categories = _hadiths.map((h) => h.category).toSet().toList();
    return ['Tous', ...categories];
  }

  // ============================================================
  // AJOUTER CETTE MÉTHODE POUR RECHERCHER
  // ============================================================
  static List<Hadith> searchHadiths(String query) {
    if (query.isEmpty) return _hadiths;
    
    final lowerQuery = query.toLowerCase();
    return _hadiths.where((hadith) {
      return hadith.french.toLowerCase().contains(lowerQuery) ||
             hadith.arabic.contains(query) ||
             hadith.explanation.toLowerCase().contains(lowerQuery) ||
             hadith.keywords.any((k) => k.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  // ============================================================
  // AJOUTER CETTE MÉTHODE POUR FILTRER PAR CATÉGORIE
  // ============================================================
  static List<Hadith> filterByCategory(String category) {
    if (category == 'Tous') return _hadiths;
    return _hadiths.where((h) => h.category == category).toList();
  }

  static Hadith? getHadithById(int id) {
    try {
      return _hadiths.firstWhere((h) => h.id == id);
    } catch (e) {
      return null;
    }
  }

  // Données par défaut
  static List<Hadith> _getDefaultHadiths() {
    return [
      Hadith(
        id: 1,
        arabic: 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ',
        transliteration: 'Innamā l-aʿmālu bin-niyyāt',
        french: 'Les actes ne valent que par les intentions',
        explanation: 'Ce hadith est l\'un des plus importants de l\'Islam.',
        source: 'An-Nawawi',
        keywords: ['intention', 'actes', 'niyyah'],
        category: 'Foi',
      ),
      Hadith(
        id: 2,
        arabic: 'بُنِيَ الإِسْلاَمُ عَلَى خَمْسٍ',
        transliteration: 'Buniya l-islāmu ʿalā khams',
        french: 'L\'Islam est bâti sur cinq piliers',
        explanation: 'Les cinq piliers de l\'Islam sont : l\'attestation de foi, la prière, la zakât, le jeûne et le pèlerinage.',
        source: 'An-Nawawi',
        keywords: ['piliers', 'Islam', 'fondements'],
        category: 'Piliers',
      ),
      Hadith(
        id: 3,
        arabic: 'الدِّينُ النَّصِيحَةُ',
        transliteration: 'Ad-dīnu n-naṣīḥah',
        french: 'La religion est la sincérité',
        explanation: 'La sincérité envers Allah, Son Prophète, les musulmans et leurs dirigeants est essentielle.',
        source: 'An-Nawawi',
        keywords: ['sincérité', 'conseil', 'religion'],
        category: 'Morale',
      ),
      Hadith(
        id: 4,
        arabic: 'الْحَلَالُ بَيِّنٌ وَالْحَرَامُ بَيِّنٌ',
        transliteration: 'Al-ḥalālu bayyinun wal-ḥarāmu bayyin',
        french: 'Le licite est clair et l\'illicite est clair',
        explanation: 'Ce hadith distingue clairement ce qui est permis de ce qui est interdit.',
        source: 'An-Nawawi',
        keywords: ['halal', 'haram', 'licite'],
        category: 'Jurisprudence',
      ),
      Hadith(
        id: 5,
        arabic: 'مَنْ بَدَّلَ دِينَهُ فَاقْتُلُوهُ',
        transliteration: 'Man baddala dīnahu faqtulūh',
        french: 'Celui qui change de religion, tuez-le',
        explanation: 'Ce hadith traite du jugement pour l\'apostasie.',
        source: 'An-Nawawi',
        keywords: ['apostasie', 'jugement', 'religion'],
        category: 'Jurisprudence',
      ),
      Hadith(
        id: 6,
        arabic: 'لاَ تَحَاسَدُوا وَلاَ تَنَاجَشُوا',
        transliteration: 'Lā taḥāsadū wa lā tanājashū',
        french: 'Ne vous enviez pas et ne vous surenchérissez pas',
        explanation: 'Ce hadith interdit la jalousie et les pratiques commerciales déloyales.',
        source: 'An-Nawawi',
        keywords: ['jalousie', 'envie', 'relations'],
        category: 'Morale',
      ),
      Hadith(
        id: 7,
        arabic: 'إِيَّاكُمْ وَالظَّنَّ',
        transliteration: 'Iyyākum waẓ-ẓanna',
        french: 'Évitez la suspicion',
        explanation: 'Il est interdit de suspecter les autres sans preuve.',
        source: 'An-Nawawi',
        keywords: ['suspicion', 'méfiance', 'relations'],
        category: 'Morale',
      ),
      Hadith(
        id: 8,
        arabic: 'أُمِرْتُ أَنْ أُقَاتِلَ النَّاسَ',
        transliteration: 'Umirtu an uqātila n-nās',
        french: 'Il m\'a été ordonné de combattre les gens',
        explanation: 'Ce hadith explique le combat pour la cause d\'Allah.',
        source: 'An-Nawawi',
        keywords: ['jihad', 'combat', 'Islam'],
        category: 'Guerre',
      ),
      Hadith(
        id: 9,
        arabic: 'مَا نَهَيْتُكُمْ عَنْهُ فَاجْتَنِبُوهُ',
        transliteration: 'Mā nahaytukum ʿanhu fajtanibūh',
        french: 'Ce que je vous ai interdit, évitez-le',
        explanation: 'Les interdictions du Prophète sont à respecter strictement.',
        source: 'An-Nawawi',
        keywords: ['interdit', 'prohibition', 'obéissance'],
        category: 'Jurisprudence',
      ),
      Hadith(
        id: 10,
        arabic: 'إِنَّ اللَّهَ طَيِّبٌ لاَ يَقْبَلُ إِلَّا طَيِّبًا',
        transliteration: 'Inna llāha ṭayyibun lā yaqbalu illā ṭayyibā',
        french: 'Allah est Bon et n\'accepte que ce qui est bon',
        explanation: 'Les bonnes œuvres doivent être faites avec des biens licites.',
        source: 'An-Nawawi',
        keywords: ['pureté', 'licite', 'acceptation'],
        category: 'Foi',
      ),
      Hadith(
        id: 11,
        arabic: 'لاَ يَزْنِي الزَّانِي حِينَ يَزْنِي وَهُوَ مُؤْمِنٌ',
        transliteration: 'Lā yaznī z-zānī ḥīna yaznī wa huwa muʾmin',
        french: 'Le fornicateur ne fornique pas en étant croyant',
        explanation: 'Lorsqu\'une personne commet un péché grave, sa foi est affaiblie.',
        source: 'An-Nawawi',
        keywords: ['péché', 'fornication', 'foi'],
        category: 'Péchés',
      ),
      Hadith(
        id: 12,
        arabic: 'إِنَّ أَحَدَكُمْ يُخْلَقُ فِي بَطْنِ أُمِّهِ',
        transliteration: 'Inna aḥadakum yukhlaqu fī baṭni ummih',
        french: 'Chacun de vous est créé dans le ventre de sa mère',
        explanation: 'Ce hadith traite du destin et de la création de l\'homme.',
        source: 'An-Nawawi',
        keywords: ['création', 'destin', 'vie'],
        category: 'Création',
      ),
      Hadith(
        id: 13,
        arabic: 'لاَ يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لأَخِيهِ',
        transliteration: 'Lā yuʾminu aḥadukum ḥattā yuḥibba li-akhīh',
        french: 'Aucun de vous n\'aura une foi parfaite tant qu\'il n\'aime pas pour son frère',
        explanation: 'La foi parfaite exige que l\'on aime pour son frère ce que l\'on aime pour soi-même.',
        source: 'An-Nawawi',
        keywords: ['amour', 'fraternité', 'foi'],
        category: 'Morale',
      ),
      Hadith(
        id: 14,
        arabic: 'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الآخِرِ',
        transliteration: 'Man kāna yuʾminu bi-llāhi wal-yawmi l-ākhir',
        french: 'Celui qui croit en Allah et au Jour Dernier',
        explanation: 'Ce hadith enseigne les bonnes manières.',
        source: 'An-Nawawi',
        keywords: ['croyance', 'voisin', 'invité'],
        category: 'Morale',
      ),
      Hadith(
        id: 15,
        arabic: 'إِذَا سَمِعْتُمْ الْمُؤَذِّنَ فَقُولُوا مِثْلَ مَا يَقُولُ',
        transliteration: 'Idhā samiʿtum al-muʾadhdhina faqūlū mithla mā yaqūl',
        french: 'Quand vous entendez l\'appel à la prière, répétez ce qu\'il dit',
        explanation: 'Il est recommandé de répéter les paroles de l\'appel à la prière.',
        source: 'An-Nawawi',
        keywords: ['appel', 'prière', 'muezzin'],
        category: 'Prière',
      ),
    ];
  }
}