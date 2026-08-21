// lib/services/stats/stats_service.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DailyStats {
  final DateTime date;
  final int salawatCount;
  final int dhikrCount;
  final int quranVerses;
  final int hadithsRead;
  final bool fasted;
  final List<String> completedGoals;

  DailyStats({
    required this.date,
    this.salawatCount = 0,
    this.dhikrCount = 0,
    this.quranVerses = 0,
    this.hadithsRead = 0,
    this.fasted = false,
    this.completedGoals = const [],
  });

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'salawatCount': salawatCount,
    'dhikrCount': dhikrCount,
    'quranVerses': quranVerses,
    'hadithsRead': hadithsRead,
    'fasted': fasted,
    'completedGoals': completedGoals,
  };

  factory DailyStats.fromJson(Map<String, dynamic> json) => DailyStats(
    date: DateTime.parse(json['date']),
    salawatCount: json['salawatCount'] ?? 0,
    dhikrCount: json['dhikrCount'] ?? 0,
    quranVerses: json['quranVerses'] ?? 0,
    hadithsRead: json['hadithsRead'] ?? 0,
    fasted: json['fasted'] ?? false,
    completedGoals: List<String>.from(json['completedGoals'] ?? []),
  );
}

class UserStats {
  final int totalSalawat;
  final int totalDhikr;
  final int totalQuranVerses;
  final int totalHadithsRead;
  final int currentStreak;
  final int totalDaysActive;
  final double averageDailySalawat;
  final Map<String, int> weeklySalawat;
  final Map<String, int> weeklyDhikr;
  final List<DailyStats> history;
  final int completedGoalsCount;

  UserStats({
    this.totalSalawat = 0,
    this.totalDhikr = 0,
    this.totalQuranVerses = 0,
    this.totalHadithsRead = 0,
    this.currentStreak = 0,
    this.totalDaysActive = 0,
    this.averageDailySalawat = 0.0,
    this.weeklySalawat = const {},
    this.weeklyDhikr = const {},
    this.history = const [],
    this.completedGoalsCount = 0,
  });
}

class StatsService {
  static final StatsService _instance = StatsService._internal();
  factory StatsService() => _instance;
  StatsService._internal();

  static const String _historyKey = 'stats_history';
  static const String _streakKey = 'current_streak';
  static const String _lastActiveKey = 'last_active_date';

  List<DailyStats> _history = [];
  int _currentStreak = 0;
  DateTime? _lastActiveDate;

  Future<void> _loadStats() async {
    final prefs = await SharedPreferences.getInstance();
    
    final historyJson = prefs.getStringList(_historyKey) ?? [];
    _history = historyJson.map((json) => DailyStats.fromJson(jsonDecode(json))).toList();
    _currentStreak = prefs.getInt(_streakKey) ?? 0;
    
    final lastActiveStr = prefs.getString(_lastActiveKey);
    if (lastActiveStr != null) {
      _lastActiveDate = DateTime.parse(lastActiveStr);
    }
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = _history.map((stats) => jsonEncode(stats.toJson())).toList();
    await prefs.setStringList(_historyKey, historyJson);
    await prefs.setInt(_streakKey, _currentStreak);
    if (_lastActiveDate != null) {
      await prefs.setString(_lastActiveKey, _lastActiveDate!.toIso8601String());
    }
  }

  Future<UserStats> getStats() async {
    await _loadStats();

    if (_history.isEmpty) {
      return UserStats();
    }

    int totalSalawat = 0;
    int totalDhikr = 0;
    int totalQuranVerses = 0;
    int totalHadithsRead = 0;
    int daysWithActivity = 0;
    int completedGoals = 0;

    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final Map<String, int> weeklySalawat = {};
    final Map<String, int> weeklyDhikr = {};

    for (final stats in _history) {
      totalSalawat += stats.salawatCount;
      totalDhikr += stats.dhikrCount;
      totalQuranVerses += stats.quranVerses;
      totalHadithsRead += stats.hadithsRead;
      completedGoals += stats.completedGoals.length;
      
      if (stats.salawatCount > 0 || stats.dhikrCount > 0) {
        daysWithActivity++;
      }

      if (stats.date.isAfter(weekStart)) {
        final dayName = _getDayName(stats.date.weekday);
        weeklySalawat[dayName] = (weeklySalawat[dayName] ?? 0) + stats.salawatCount;
        weeklyDhikr[dayName] = (weeklyDhikr[dayName] ?? 0) + stats.dhikrCount;
      }
    }

    final totalDays = _history.length;
    final double avgSalawat = totalDays > 0 ? totalSalawat / totalDays : 0.0;

    return UserStats(
      totalSalawat: totalSalawat,
      totalDhikr: totalDhikr,
      totalQuranVerses: totalQuranVerses,
      totalHadithsRead: totalHadithsRead,
      currentStreak: _currentStreak,
      totalDaysActive: daysWithActivity,
      averageDailySalawat: avgSalawat,
      weeklySalawat: weeklySalawat,
      weeklyDhikr: weeklyDhikr,
      history: _history,
      completedGoalsCount: completedGoals,
    );
  }

  // ============================================================
  // ENREGISTRER UNE ACTIVITÉ
  // ============================================================
  Future<void> recordActivity({
    int salawatCount = 0,
    int dhikrCount = 0,
    int quranVerses = 0,
    int hadithsRead = 0,
    bool fasted = false,
    List<String> completedGoals = const [],
  }) async {
    await _loadStats();

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    // Vérifier si on a déjà enregistré aujourd'hui
    int existingIndex = -1;
    for (int i = 0; i < _history.length; i++) {
      final stats = _history[i];
      if (stats.date.year == today.year &&
          stats.date.month == today.month &&
          stats.date.day == today.day) {
        existingIndex = i;
        break;
      }
    }

    DailyStats todayStats;

    if (existingIndex != -1) {
      final existing = _history[existingIndex];
      todayStats = DailyStats(
        date: today,
        salawatCount: existing.salawatCount + salawatCount,
        dhikrCount: existing.dhikrCount + dhikrCount,
        quranVerses: existing.quranVerses + quranVerses,
        hadithsRead: existing.hadithsRead + hadithsRead,
        fasted: existing.fasted || fasted,
        completedGoals: [...existing.completedGoals, ...completedGoals],
      );
      _history[existingIndex] = todayStats;
    } else {
      todayStats = DailyStats(
        date: today,
        salawatCount: salawatCount,
        dhikrCount: dhikrCount,
        quranVerses: quranVerses,
        hadithsRead: hadithsRead,
        fasted: fasted,
        completedGoals: completedGoals,
      );
      _history.add(todayStats);
    }

    await _updateStreak(today);
    await _saveHistory();
    
    print('📊 Stats: +$salawatCount Salawat, +$dhikrCount Dhikr');
  }

  Future<void> _updateStreak(DateTime today) async {
    if (_lastActiveDate == null) {
      _currentStreak = 1;
      _lastActiveDate = today;
      return;
    }

    final lastDate = DateTime(
      _lastActiveDate!.year,
      _lastActiveDate!.month,
      _lastActiveDate!.day,
    );
    final todayDate = DateTime(today.year, today.month, today.day);
    
    final difference = todayDate.difference(lastDate).inDays;

    if (difference == 0) {
      return;
    } else if (difference == 1) {
      _currentStreak++;
    } else {
      _currentStreak = 1;
    }

    _lastActiveDate = today;
  }

  String _getDayName(int weekday) {
    const days = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
    return days[weekday - 1];
  }

  Future<void> resetStats() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
    await prefs.remove(_streakKey);
    await prefs.remove(_lastActiveKey);
    _history = [];
    _currentStreak = 0;
    _lastActiveDate = null;
  }
}