// lib/services/calendar/islamic_calendar_service.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math';

class IslamicEvent {
  final String id;
  final String title;
  final String arabic;
  final String description;
  final String category;
  final DateTime gregorianDate;
  final String islamicDate;
  final List<String> recommendedActs;
  final String dua;
  final String significance;
  final String emoji;

  IslamicEvent({
    required this.id,
    required this.title,
    required this.arabic,
    required this.description,
    required this.category,
    required this.gregorianDate,
    required this.islamicDate,
    required this.recommendedActs,
    required this.dua,
    required this.significance,
    required this.emoji,
  });

  bool get isToday {
    final now = DateTime.now();
    return gregorianDate.year == now.year &&
           gregorianDate.month == now.month &&
           gregorianDate.day == now.day;
  }

  bool get isComingSoon {
    final now = DateTime.now();
    final difference = gregorianDate.difference(now).inDays;
    return difference >= 0 && difference <= 7;
  }

  int get daysUntil {
    final now = DateTime.now();
    return gregorianDate.difference(now).inDays;
  }
}

class IslamicCalendarService {
  static final IslamicCalendarService _instance = IslamicCalendarService._internal();
  factory IslamicCalendarService() => _instance;
  IslamicCalendarService._internal();

  List<IslamicEvent> _events = [];
  bool _isLoaded = false;

  Future<List<IslamicEvent>> getEvents() async {
    if (_isLoaded && _events.isNotEmpty) {
      return _events;
    }
    _events = _generateEvents();
    _isLoaded = true;
    return _events;
  }

  List<IslamicEvent> _generateEvents() {
    final now = DateTime.now();
    final year = now.year;

    // Calculer les dates islamiques (approximatives)
    final events = [
      // ============================================================
      // MOIS DE MUHARRAM
      // ============================================================
      IslamicEvent(
        id: '1',
        title: 'Muharram - Nouvel an islamique',
        arabic: 'المحرم - رأس السنة الهجرية',
        description: 'Le premier mois du calendrier islamique. C\'est un mois sacré où il est recommandé de jeûner.',
        category: 'Mois sacrés',
        gregorianDate: _calculateIslamicDate(year, 1, 1),
        islamicDate: '1 Muharram ${_getHijriYear(year)}',
        recommendedActs: [
          'Jeûner le jour de Achoura (10 Muharram)',
          'Faire des invocations pour la nouvelle année',
          'Réfléchir sur sa vie et ses objectifs',
          'Lire le Coran',
          'Faire des aumônes',
        ],
        dua: 'اللَّهُمَّ أَدْخِلْهُ عَلَيْنَا بِالأَمْنِ وَالإِيمَانِ',
        significance: 'Nouvel an islamique - Premier mois de l\'année hégirienne',
        emoji: '🌙',
      ),
      // ============================================================
      // ACHOURA
      // ============================================================
      IslamicEvent(
        id: '2',
        title: 'Achoura',
        arabic: 'عاشوراء',
        description: 'Jour de Achoura, 10e jour du mois de Muharram. Jour de jeûne recommandé.',
        category: 'Jours importants',
        gregorianDate: _calculateIslamicDate(year, 1, 10),
        islamicDate: '10 Muharram ${_getHijriYear(year)}',
        recommendedActs: [
          'Jeûner le jour de Achoura',
          'Jeûner le jour précédent (9 Muharram)',
          'Faire des invocations',
          'Aider les pauvres',
          'Faire des actes de bienfaisance',
        ],
        dua: 'سُبْحَانَ اللَّهِ رَبِّ الْعَرْشِ الْعَظِيمِ',
        significance: 'Jour où Allah a sauvé Moïse (Moussa) et les enfants d\'Israël',
        emoji: '⭐',
      ),
      // ============================================================
      // RAMADAN
      // ============================================================
      IslamicEvent(
        id: '3',
        title: 'Début du Ramadan',
        arabic: 'بداية رمضان',
        description: 'Début du mois sacré du Ramadan, mois du jeûne et du Coran.',
        category: 'Ramadan',
        gregorianDate: _calculateIslamicDate(year, 9, 1),
        islamicDate: '1 Ramadan ${_getHijriYear(year)}',
        recommendedActs: [
          'Jeûner du lever au coucher du soleil',
          'Lire et méditer le Coran',
          'Faire les prières de Tarawih',
          'Faire des invocations (Du\'a)',
          'Donner la Zakat et faire l\'aumône',
          'Se repentir et demander pardon',
        ],
        dua: 'اللَّهُمَّ أَهْلِلْهُ عَلَيْنَا بِالْيُمْنِ وَالْإِيمَانِ',
        significance: 'Mois sacré du jeûne, de la prière et de la dévotion',
        emoji: '🌙',
      ),
      // ============================================================
      // LAYLAT AL-QADR
      // ============================================================
      IslamicEvent(
        id: '4',
        title: 'Laylat al-Qadr (Nuit du Destin)',
        arabic: 'ليلة القدر',
        description: 'La nuit du Destin, meilleure que mille mois. Une des 10 dernières nuits du Ramadan.',
        category: 'Ramadan',
        gregorianDate: _calculateIslamicDate(year, 9, 27),
        islamicDate: '27 Ramadan ${_getHijriYear(year)}',
        recommendedActs: [
          'Passer la nuit en prière',
          'Réciter le Coran',
          'Faire des invocations',
          'Demander pardon à Allah',
          'Faire des aumônes',
          'Se repentir sincèrement',
        ],
        dua: 'اللَّهُمَّ إِنَّكَ عَفُوٌّ كَرِيمٌ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي',
        significance: 'Nuit meilleure que mille mois - Révélation du Coran',
        emoji: '✨',
      ),
      // ============================================================
      // AÏD EL-FITR
      // ============================================================
      IslamicEvent(
        id: '5',
        title: 'Aïd el-Fitr',
        arabic: 'عيد الفطر',
        description: 'La fête de la rupture du jeûne, marque la fin du Ramadan.',
        category: 'Aïd',
        gregorianDate: _calculateIslamicDate(year, 10, 1),
        islamicDate: '1 Shawwal ${_getHijriYear(year)}',
        recommendedActs: [
          'Prier la prière de l\'Aïd en congrégation',
          'Donner la Zakat al-Fitr',
          'Fêter en famille',
          'Échanger des vœux',
          'Rendre visite aux proches',
          'Faire des aumônes',
        ],
        dua: 'تَقَبَّلَ اللَّهُ مِنَّا وَمِنْكُمْ',
        significance: 'Fête marquant la fin du Ramadan',
        emoji: '🎉',
      ),
      // ============================================================
      // AÏD EL-ADHA
      // ============================================================
      IslamicEvent(
        id: '6',
        title: 'Aïd el-Adha (Fête du Sacrifice)',
        arabic: 'عيد الأضحى',
        description: 'La fête du sacrifice, commémore le sacrifice du Prophète Ibrahim.',
        category: 'Aïd',
        gregorianDate: _calculateIslamicDate(year, 12, 10),
        islamicDate: '10 Dhu al-Hijjah ${_getHijriYear(year)}',
        recommendedActs: [
          'Prier la prière de l\'Aïd',
          'Sacrifier un animal (si possible)',
          'Donner de la viande aux pauvres',
          'Fêter en famille',
          'Faire des invocations',
          'Visiter les proches',
        ],
        dua: 'اللَّهُمَّ تَقَبَّلْ مِنَّا هَذَا الْقُرْبَانَ',
        significance: 'Fête du sacrifice commémorant le sacrifice d\'Ibrahim',
        emoji: '🐑',
      ),
      // ============================================================
      // JOURS BLANCS (AYYAM AL-BEED)
      // ============================================================
      IslamicEvent(
        id: '7',
        title: 'Jours blancs (Ayyam al-Beed)',
        arabic: 'أيام البيض',
        description: 'Les 13, 14 et 15 de chaque mois lunaire. Jours de jeûne recommandés.',
        category: 'Jours recommandés',
        gregorianDate: _calculateIslamicDate(year, 1, 13),
        islamicDate: '13 Muharram ${_getHijriYear(year)}',
        recommendedActs: [
          'Jeûner les 13, 14 et 15 du mois',
          'Réciter des invocations',
          'Lire le Coran',
          'Faire des aumônes',
        ],
        dua: 'اللَّهُمَّ بَارِكْ لَنَا فِي يَوْمِنَا هَذَا',
        significance: 'Jours de jeûne recommandés (pleine lune)',
        emoji: '☀️',
      ),
      // ============================================================
      // MAWLID AN-NABAWI
      // ============================================================
      IslamicEvent(
        id: '8',
        title: 'Mawlid an-Nabawi',
        arabic: 'المولد النبوي',
        description: 'Naissance du Prophète Muhammad ﷺ, célébrée le 12 Rabi al-Awwal.',
        category: 'Événements',
        gregorianDate: _calculateIslamicDate(year, 3, 12),
        islamicDate: '12 Rabi al-Awwal ${_getHijriYear(year)}',
        recommendedActs: [
          'Réciter des Salawat sur le Prophète',
          'Étudier la vie du Prophète',
          'Faire des invocations',
          'Faire des aumônes en son nom',
          'Rendre visite aux proches',
        ],
        dua: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ',
        significance: 'Naissance du Prophète Muhammad ﷺ',
        emoji: '🌟',
      ),
      // ============================================================
      // ISRA WA MI'RAJ
      // ============================================================
      IslamicEvent(
        id: '9',
        title: 'Isra wa Mi\'raj',
        arabic: 'الإسراء والمعراج',
        description: 'Le voyage nocturne du Prophète ﷺ de La Mecque à Jérusalem puis au ciel.',
        category: 'Événements',
        gregorianDate: _calculateIslamicDate(year, 7, 27),
        islamicDate: '27 Rajab ${_getHijriYear(year)}',
        recommendedActs: [
          'Passer la nuit en prière',
          'Réciter le Coran',
          'Faire des invocations',
          'Se souvenir du voyage du Prophète',
          'Faire des aumônes',
        ],
        dua: 'سُبْحَانَ الَّذِي أَسْرَى بِعَبْدِهِ لَيْلًا',
        significance: 'Voyage nocturne du Prophète ﷺ de La Mecque à Jérusalem',
        emoji: '🕌',
      ),
      // ============================================================
      // ASSAFA
      // ============================================================
      IslamicEvent(
        id: '10',
        title: 'Jour de Arafa',
        arabic: 'يوم عرفة',
        description: 'Le 9e jour de Dhu al-Hijjah, jour le plus important du Hajj.',
        category: 'Hajj',
        gregorianDate: _calculateIslamicDate(year, 12, 9),
        islamicDate: '9 Dhu al-Hijjah ${_getHijriYear(year)}',
        recommendedActs: [
          'Jeûner (pour ceux qui ne font pas le Hajj)',
          'Faire des invocations',
          'Demander pardon',
          'Faire des aumônes',
          'Se repentir sincèrement',
        ],
        dua: 'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ',
        significance: 'Jour le plus important du Hajj',
        emoji: '🕋',
      ),
    ];

    return events;
  }

  // ============================================================
  // CALCUL DES DATES ISLAMIQUES (APPROXIMATIF)
  // ============================================================
  DateTime _calculateIslamicDate(int year, int month, int day) {
    // Approche simplifiée pour calculer les dates islamiques
    // Convertir l'année grégorienne en année hégirienne
    final hijriYear = _getHijriYear(year);
    
    // Calculer le nombre de jours depuis le début de l'année hégirienne
    // Approche simplifiée : chaque mois lunaire fait environ 29.5 jours
    final days = (month - 1) * 29.5 + day;
    
    // Convertir en jours grégoriens
    // Le 1er Muharram 1445 correspond environ au 19 juillet 2023
    final baseDate = DateTime(2023, 7, 19); // 1 Muharram 1445
    final daysDiff = days - (1 * 29.5 + 1); // Différence par rapport au 1er Muharram
    
    final daysToAdd = (hijriYear - 1445) * 354.367 + daysDiff;
    
    return baseDate.add(Duration(days: daysToAdd.round()));
  }

  int _getHijriYear(int year) {
    // Conversion approximative
    return year - 622 + ((year - 622) ~/ 33);
  }

  // ============================================================
  // MOMENTS D'EXAUCEMENT
  // ============================================================
  List<Map<String, dynamic>> getBlessedMoments() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return [
      {
        'title': 'Dernier tiers de la nuit',
        'arabic': 'الثلث الأخير من الليل',
        'description': 'Allah descend au ciel le plus bas pendant le dernier tiers de la nuit.',
        'time': _getLastThirdOfNight(today),
        'emoji': '🌙',
        'recommendation': 'Prier, faire des invocations, demander pardon',
        'hadith': 'Le Prophète ﷺ a dit : "Notre Seigneur descend chaque nuit au ciel le plus bas..."',
      },
      {
        'title': 'Entre l\'Adhan et l\'Iqama',
        'arabic': 'بين الأذان والإقامة',
        'description': 'Moment privilégié pour faire des invocations entre les deux appels à la prière.',
        'time': 'Au moment de chaque prière',
        'emoji': '🕌',
        'recommendation': 'Faire des invocations, lire le Coran',
        'hadith': 'Le Prophète ﷺ a dit : "L\'invocation entre l\'Adhan et l\'Iqama n\'est pas rejetée."',
      },
      {
        'title': 'Le Vendredi (Jumu\'ah)',
        'arabic': 'يوم الجمعة',
        'description': 'Il y a une heure spéciale le vendredi où les invocations sont exaucées.',
        'time': 'Vendredi, entre l\'Adhan du vendredi et la fin du sermon',
        'emoji': '🕌',
        'recommendation': 'Faire des invocations, lire la sourate Al-Kahf',
        'hadith': 'Le Prophète ﷺ a dit : "Il y a une heure le vendredi où Allah exauce."',
      },
      {
        'title': 'Pendant les jours bénis',
        'arabic': 'الأيام المباركة',
        'description': 'Les 10 premiers jours de Dhu al-Hijjah, le mois de Ramadan...',
        'time': 'Ramadan, 10 jours de Dhu al-Hijjah',
        'emoji': '⭐',
        'recommendation': 'Multiplier les actes d\'adoration',
        'hadith': 'Le Prophète ﷺ a dit : "Il n\'y a pas de jours où les bonnes actions sont plus aimées..."',
      },
      {
        'title': 'Moment de la prosternation (Sujud)',
        'arabic': 'في السجود',
        'description': 'Le moment le plus proche entre le serviteur et son Seigneur.',
        'time': 'Pendant la prière, en prosternation',
        'emoji': '🧎',
        'recommendation': 'Faire des invocations sincères',
        'hadith': 'Le Prophète ﷺ a dit : "Le serviteur est le plus proche de son Seigneur en se prosternant."',
      },
      {
        'title': 'Après la prière obligatoire',
        'arabic': 'دبر الصلاة المكتوبة',
        'description': 'Les invocations après les prières obligatoires sont exaucées.',
        'time': 'Juste après les 5 prières obligatoires',
        'emoji': '🕌',
        'recommendation': 'Faire des invocations, réciter les invocations recommandées',
        'hadith': 'Le Prophète ﷺ faisait des invocations après chaque prière.',
      },
    ];
  }

  String _getLastThirdOfNight(DateTime day) {
    // Calcul du dernier tiers de la nuit
    final fajrTime = DateTime(day.year, day.month, day.day, 5, 0); // Fajr
    final ishaTime = DateTime(day.year, day.month, day.day, 21, 0); // Isha
    
    final nightDuration = fajrTime.difference(ishaTime);
    final lastThirdStart = fajrTime.subtract(nightDuration * 1~/3);
    
    return 'De ${_formatTime(lastThirdStart)} à ${_formatTime(fajrTime)}';
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}