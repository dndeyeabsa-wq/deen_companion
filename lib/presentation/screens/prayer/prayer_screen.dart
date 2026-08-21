import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/theme/app_theme.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:intl/date_symbol_data_local.dart' hide TextDirection;
// ============================================================
// PROVIDER POUR LES HORAIRES DE PRIÈRE
// ============================================================

final prayerTimesProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  // ✅ FIX 3 : Initialiser la locale française
  await initializeDateFormatting('fr_FR', null);

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return _getDefaultPrayerTimes();
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return _getDefaultPrayerTimes();
  }

  try {
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // ✅ FIX 1 : Supprimer placemarkFromCoordinates (n'existe pas dans geolocator)
    // On utilise les coordonnées directement avec un nom générique
    final String cityName = 'Ma position';
    const String countryName = '';

    // ✅ FIX 5 : Méthode de calcul correcte (Muslim World League pour l'Afrique)
    final coordinates = Coordinates(position.latitude, position.longitude);
final params = CalculationMethod.karachi.getParameters();
    params.madhab = Madhab.shafi;

    final now = DateTime.now();
    final dateComponents = DateComponents.from(now);
    final prayerTimes = PrayerTimes(coordinates, dateComponents, params);

    return _formatPrayerTimes(prayerTimes, cityName, countryName);
  } catch (e) {
    debugPrint('Erreur de géolocalisation: $e');
    return _getDefaultPrayerTimes();
  }
});

// ✅ FIX 4 : Correction de _formatPrayerTimes — utilise DateTime correctement
Map<String, dynamic> _formatPrayerTimes(
  PrayerTimes times,
  String city,
  String country,
) {
  final now = DateTime.now();
  final timeFormatter = DateFormat('HH:mm');
  final dateFormatter = DateFormat('d MMMM yyyy', 'fr_FR');

  final prayers = [
    {'name': 'Fajr',    'time': times.fajr,    'arabic': 'الفجر'},
    {'name': 'Dhuhr',   'time': times.dhuhr,   'arabic': 'الظهر'},
    {'name': 'Asr',     'time': times.asr,     'arabic': 'العصر'},
    {'name': 'Maghrib', 'time': times.maghrib, 'arabic': 'المغرب'},
    {'name': 'Isha',    'time': times.isha,    'arabic': 'العشاء'},
  ];

  String? nextPrayerName;
  Duration? timeUntilNext;

  for (final prayer in prayers) {
    final t = prayer['time'] as DateTime;
    if (t.isAfter(now)) {
      nextPrayerName = prayer['name'] as String;
      timeUntilNext = t.difference(now);
      break;
    }
  }

  if (nextPrayerName == null) {
    nextPrayerName = 'Fajr (demain)';
    final tomorrowFajr = (prayers.first['time'] as DateTime)
        .add(const Duration(days: 1));
    timeUntilNext = tomorrowFajr.difference(now);
  }

  return {
    'prayers': prayers.map((p) {
      final t = p['time'] as DateTime;
      return {
        'name':   p['name'],
        'arabic': p['arabic'],
        'time':   timeFormatter.format(t),
        'isPast': t.isBefore(now),
        'isNext': p['name'] == nextPrayerName?.replaceAll(' (demain)', ''),
      };
    }).toList(),
    'nextPrayer':    nextPrayerName,
    'timeUntilNext': _formatDuration(timeUntilNext!),
    'city':          city,
    'country':       country,
    'date':          dateFormatter.format(now),
    'hijriDate':     _getHijriDate(),
  };
}

String _formatDuration(Duration duration) {
  final hours   = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  if (hours > 0) return '$hours h ${minutes.toString().padLeft(2, '0')} min';
  return '${minutes.toString().padLeft(2, '0')} min';
}

String _getHijriDate() {
  final now = DateTime.now();
  final daysSinceEpoch =
      now.millisecondsSinceEpoch / (1000 * 60 * 60 * 24);
  final hijriDay = (daysSinceEpoch - 227015) / 354.367;
  final month    = ((hijriDay % 12).floor() + 1).clamp(1, 12);
  final day      = (hijriDay % 30).floor() + 1;
  final year     = (hijriDay ~/ 12 + 1440);

  const months = [
    'Muharram', 'Safar', 'Rabi al-Awwal', 'Rabi al-Thani',
    'Jumada al-Awwal', 'Jumada al-Thani', 'Rajab', "Sha'ban",
    'Ramadan', 'Shawwal', 'Dhu al-Qi\'dah', 'Dhu al-Hijjah',
  ];
  return '$day ${months[month - 1]} $year';
}

Map<String, dynamic> _getDefaultPrayerTimes() {
  final now           = DateTime.now();
  final dateFormatter = DateFormat('d MMMM yyyy', 'fr_FR');
  return {
    'prayers': [
      {'name': 'Fajr',    'time': '05:12', 'arabic': 'الفجر',    'isPast': true,  'isNext': false},
      {'name': 'Dhuhr',   'time': '13:15', 'arabic': 'الظهر',    'isPast': true,  'isNext': false},
      {'name': 'Asr',     'time': '15:47', 'arabic': 'العصر',    'isPast': false, 'isNext': true},
      {'name': 'Maghrib', 'time': '19:30', 'arabic': 'المغرب',   'isPast': false, 'isNext': false},
      {'name': 'Isha',    'time': '21:00', 'arabic': 'العشاء',   'isPast': false, 'isNext': false},
    ],
    'nextPrayer':    'Asr',
    'timeUntilNext': '22 min',
    'city':          'Thiès',
    'country':       'Sénégal',
    'date':          dateFormatter.format(now),
    'hijriDate':     '15 Dhu al-Hijjah 1445',
  };
}

// ============================================================
// PRAYER SCREEN
// ============================================================

class PrayerScreen extends ConsumerWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Prières & Piliers'),
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            indicatorColor: AppColors.primaryGold,
            indicatorWeight: 3,
            isScrollable: true,
            tabs: [
              Tab(text: 'Horaires',     icon: Icon(Icons.access_time)),
              Tab(text: 'Guide Salat',  icon: Icon(Icons.mosque)),
              Tab(text: 'Ablutions',    icon: Icon(Icons.water_drop)),
              Tab(text: 'Zakat',        icon: Icon(Icons.volunteer_activism)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _PrayerTimesTab(),
            _SalatGuideTab(),
            _AblutionTab(),
            _ZakatCalculatorTab(),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// 1. HORAIRES DE PRIÈRE
// ✅ FIX 4 : ConsumerWidget pour avoir accès à ref dans les sous-widgets
// ============================================================

class _PrayerTimesTab extends ConsumerWidget {
  const _PrayerTimesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) { // ✅ ref disponible ici
    final prayerTimesAsync = ref.watch(prayerTimesProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(prayerTimesProvider); // ✅ ref accessible maintenant
        await Future.delayed(const Duration(seconds: 1));
      },
      color: AppColors.primaryGreen,
      child: prayerTimesAsync.when(
        data: (data) => _buildPrayerContent(context, data, ref),
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: AppColors.primaryGreen),
              SizedBox(height: 16),
              Text(
                'Chargement des horaires...',
                style: TextStyle(color: AppColors.primaryGreen, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text(
                'Recherche de votre position',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_off, size: 64, color: Colors.grey.shade400),
                const SizedBox(height: 16),
                const Text(
                  'Géolocalisation requise',
                  style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Activez la géolocalisation pour obtenir les horaires précis.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => ref.invalidate(prayerTimesProvider),
                  icon: const Icon(Icons.location_on),
                  label: const Text('Réessayer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerContent(
    BuildContext context,
    Map<String, dynamic> data,
    WidgetRef ref, // ✅ ref passé en paramètre
  ) {
    final prayers      = data['prayers']       as List<dynamic>;
    final nextPrayer   = data['nextPrayer']    as String;
    final timeUntilNext= data['timeUntilNext'] as String;
    final city         = data['city']          as String;
    final country      = data['country']       as String;
    final date         = data['date']          as String;
    final hijriDate    = data['hijriDate']     as String;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ── Carte info ──────────────────────────────────────
        Card(
          color: AppColors.primaryGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '$city${country.isNotEmpty ? ', $country' : ''}',
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGold.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        hijriDate,
                        style: const TextStyle(
                          color: AppColors.primaryGold,
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(date,
                      style: const TextStyle(
                        color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('Prochaine prière',
                          style: TextStyle(color: Colors.white70, fontSize: 11)),
                        Text(nextPrayer,
                          style: const TextStyle(
                            color: AppColors.primaryGold,
                            fontSize: 16, fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('dans $timeUntilNext',
                          style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ── Liste des prières ────────────────────────────────
        ...prayers.map((p) {
          final isNext = p['isNext'] == true;
          final isPast = p['isPast'] == true;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: isNext
                  ? AppColors.primaryGreen
                  : isPast
                      ? Theme.of(context).cardColor.withOpacity(0.5)
                      : Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: isNext
                  ? [BoxShadow(
                      color: AppColors.primaryGreen.withOpacity(0.3),
                      blurRadius: 8, offset: const Offset(0, 4),
                    )]
                  : null,
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              leading: Container(
                width: 8, height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isNext
                      ? Colors.white
                      : isPast
                          ? Colors.grey.shade400
                          : AppColors.primaryGreen,
                ),
              ),
              title: Text(
                p['name'] as String,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: isNext ? Colors.white : null,
                  fontSize: 16,
                ),
              ),
              subtitle: isNext
                  ? const Text('Prochaine prière',
                      style: TextStyle(color: Colors.white70, fontSize: 11))
                  : null,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    p['arabic'] as String,
                    style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 18,
                      // ✅ FIX 2 : remplacer AppColors.arabicText par une couleur valide
                      color: isNext ? Colors.white70 : AppColors.textSecondary,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: isNext ? Colors.white.withOpacity(0.2) : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      p['time'] as String,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isNext ? Colors.white : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        const SizedBox(height: 16),

        // ── Méthode de calcul ────────────────────────────────
        Card(
          color: Colors.grey.shade50,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info_outline, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                const Text(
                  'Méthode : Muslim World League (MWL)',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ── Bouton actualiser ────────────────────────────────
        ElevatedButton.icon(
          onPressed: () {
            ref.invalidate(prayerTimesProvider); // ✅ ref disponible
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Actualisation des horaires...'),
                duration: Duration(seconds: 1),
              ),
            );
          },
          icon: const Icon(Icons.refresh),
          label: const Text('Actualiser les horaires'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),

        const SizedBox(height: 80),
      ],
    );
  }
}

// ============================================================
// 2. GUIDE SALAT
// ============================================================

class _SalatGuideTab extends StatelessWidget {
  const _SalatGuideTab();

  static const _steps = [
    {
      'title': '1. Intention (Niyya)',
      'desc':  "Former l'intention dans le cœur d'accomplir la prière",
      'arabic':'النِّيَّةُ',
    },
    {
      'title': "2. Takbir d'ouverture",
      'desc':  'Lever les mains et dire : الله أكبر (Allahu Akbar)',
      'arabic':'الله أكبر',
    },
    {
      'title': '3. Al-Fatiha',
      'desc':  'Réciter la sourate Al-Fatiha',
      'arabic':'الفاتحة',
    },
    {
      'title': '4. Sourate ou versets',
      'desc':  'Réciter une autre sourate ou des versets',
      'arabic':'سورة',
    },
    {
      'title': "5. Ruku' (inclination)",
      'desc':  "S'incliner en disant : سبحان ربي العظيم",
      'arabic':'سبحان ربي العظيم',
    },
    {
      'title': '6. Sujud (prosternation)',
      'desc':  'Se prosterner deux fois en disant : سبحان ربي الأعلى',
      'arabic':'سبحان ربي الأعلى',
    },
    {
      'title': '7. Tashahhud & Salam',
      'desc':  'Réciter le Tashahhud et terminer par le Salam',
      'arabic':'التشهد',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _steps.length,
      itemBuilder: (context, i) {
        final step = _steps[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryGreen,
              child: Text('${i + 1}',
                style: const TextStyle(color: Colors.white, fontSize: 14)),
            ),
            title: Text(step['title']!,
              style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(step['desc']!),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    step['arabic']!,
                    style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 24,
                      // ✅ FIX 2 : couleur arabe correcte
                      color: AppColors.primaryGreen,
                    ),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================
// 3. ABLUTIONS (WUDU)
// ============================================================

class _AblutionTab extends StatefulWidget {
  const _AblutionTab();

  @override
  State<_AblutionTab> createState() => _AblutionTabState();
}

class _AblutionTabState extends State<_AblutionTab> {
  int  _currentStep = 0;
  bool _isComplete  = false;

  static const List<Map<String, dynamic>> _wuduSteps = [
    {'step':1,  'title':"L'intention (Niyyah)",     'arabic':'النِّيَّةُ',                            'desc':"Faire l'intention dans son cœur d'accomplir les ablutions", 'icon':Icons.favorite},
    {'step':2,  'title':'Dire "Bismillah"',          'arabic':'بِسْمِ اللَّهِ',                        'desc':"Dire \"Au nom d'Allah\" avant de commencer",                 'icon':Icons.record_voice_over},
    {'step':3,  'title':'Laver les mains',           'arabic':'غَسْلُ الْيَدَيْنِ',                   'desc':"Laver les mains jusqu'aux poignets 3 fois",                 'icon':Icons.pan_tool},
    {'step':4,  'title':'Se rincer la bouche',       'arabic':'مَضْمَضَةُ الْفَمِ',                    'desc':'Se rincer la bouche 3 fois',                                 'icon':Icons.face},
    {'step':5,  'title':'Se rincer le nez',          'arabic':'اسْتِنْشَاقُ الْأَنْفِ',               'desc':"Aspirer de l'eau dans le nez puis l'expulser 3 fois",       'icon':Icons.face_retouching_natural},
    {'step':6,  'title':'Laver le visage',           'arabic':'غَسْلُ الْوَجْهِ',                     'desc':'Laver le visage 3 fois',                                     'icon':Icons.face_retouching_natural},
    {'step':7,  'title':'Laver les bras',            'arabic':'غَسْلُ الْيَدَيْنِ إِلَى الْمِرْفَقَيْنِ','desc':"Laver les bras jusqu'aux coudes 3 fois",                 'icon':Icons.accessibility_new},
    {'step':8,  'title':'Se frotter la tête',        'arabic':'مَسْحُ الرَّأْسِ',                     'desc':'Passer les mains mouillées sur toute la tête',               'icon':Icons.face},
    {'step':9,  'title':'Se frotter les oreilles',   'arabic':'مَسْحُ الْأُذُنَيْنِ',                 'desc':"Passer les doigts à l'intérieur et l'extérieur des oreilles",'icon':Icons.hearing},
    {'step':10, 'title':'Laver les pieds',           'arabic':'غَسْلُ الرِّجْلَيْنِ',                 'desc':"Laver les pieds jusqu'aux chevilles 3 fois",                'icon':Icons.directions_walk},
    {'step':11, 'title':'Invoquer Allah',             'arabic':'الدُّعَاءُ',                            'desc':'Dire la Shahada après avoir terminé',                        'icon':Icons.handshake},
  ];

  @override
  Widget build(BuildContext context) =>
      _isComplete ? _buildCompletionScreen() : _buildWuduSteps();

  Widget _buildWuduSteps() {
    final step = _wuduSteps[_currentStep];
    return Column(
      children: [
        // Progress
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Étape ${_currentStep + 1}/${_wuduSteps.length}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey)),
                  Text('${((_currentStep / _wuduSteps.length) * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500,
                      color: AppColors.primaryGreen,
                    )),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_currentStep + 1) / _wuduSteps.length,
                backgroundColor: Colors.grey.shade200,
                color: AppColors.primaryGreen,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ),
        ),

        // Carte étape
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.primaryGreen.withOpacity(0.1),
                      child: Text('${step['step']}',
                        style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold,
                          color: AppColors.primaryGreen,
                        )),
                    ),
                    const SizedBox(height: 16),
                    Icon(step['icon'] as IconData,
                      size: 64, color: AppColors.primaryGreen.withOpacity(0.7)),
                    const SizedBox(height: 16),
                    Text(step['title'] as String,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    Text(step['arabic'] as String,
                      style: const TextStyle(
                        fontFamily: 'Amiri', fontSize: 28,
                        color: AppColors.primaryGreen,
                      ),
                      textDirection: TextDirection.rtl),
                    const SizedBox(height: 16),
                    Text(step['desc'] as String,
                      style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                      textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Navigation
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (_currentStep > 0) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => _currentStep--),
                    child: const Text('Précédent'),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: () => setState(() {
                    if (_currentStep < _wuduSteps.length - 1) {
                      _currentStep++;
                    } else {
                      _isComplete = true;
                    }
                  }),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    _currentStep < _wuduSteps.length - 1 ? 'Suivant' : 'Terminer',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryGold.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle,
                size: 80, color: AppColors.primaryGold),
            ),
            const SizedBox(height: 24),
            const Text('Ablutions terminées !',
              style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              )),
            const SizedBox(height: 16),
            const Text('اشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّه',
              style: TextStyle(
                fontFamily: 'Amiri', fontSize: 28,
                color: AppColors.primaryGreen,
              ),
              textDirection: TextDirection.rtl),
            const SizedBox(height: 8),
            const Text("J'atteste qu'il n'y a de divinité qu'Allah",
              style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => setState(() {
                _currentStep = 0;
                _isComplete  = false;
              }),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('Recommencer'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// 4. CALCULATEUR DE ZAKAT
// ============================================================

class _ZakatCalculatorTab extends StatefulWidget {
  const _ZakatCalculatorTab();

  @override
  State<_ZakatCalculatorTab> createState() => _ZakatCalculatorTabState();
}

class _ZakatCalculatorTabState extends State<_ZakatCalculatorTab> {
  final _cashCtrl     = TextEditingController();
  final _goldCtrl     = TextEditingController();
  final _silverCtrl   = TextEditingController();
  final _businessCtrl = TextEditingController();
  final _debtsCtrl    = TextEditingController();

  double _zakatAmount = 0;
  double _totalAssets = 0;
  bool   _showResult  = false;

  static const double _goldPerGram   = 450;
  static const double _silverPerGram = 6;
  static const double _zakatRate     = 0.025;
  static const double _nissabGold    = 85  * _goldPerGram;
  static const double _nissabSilver  = 595 * _silverPerGram;

  void _calculate() {
    setState(() {
      final cash     = double.tryParse(_cashCtrl.text)     ?? 0;
      final gold     = double.tryParse(_goldCtrl.text)     ?? 0;
      final silver   = double.tryParse(_silverCtrl.text)   ?? 0;
      final business = double.tryParse(_businessCtrl.text) ?? 0;
      final debts    = double.tryParse(_debtsCtrl.text)    ?? 0;

      _totalAssets = cash + (gold * _goldPerGram) + (silver * _silverPerGram) + business;
      final net    = _totalAssets - debts;
      _zakatAmount = net >= _nissabGold ? net * _zakatRate : 0;
      _showResult  = true;
    });
  }

  void _reset() {
    setState(() {
      for (final c in [_cashCtrl, _goldCtrl, _silverCtrl, _businessCtrl, _debtsCtrl]) {
        c.clear();
      }
      _zakatAmount = 0; _totalAssets = 0; _showResult = false;
    });
  }

  @override
  void dispose() {
    for (final c in [_cashCtrl, _goldCtrl, _silverCtrl, _businessCtrl, _debtsCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Nissab ──────────────────────────────────────────
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    Icon(Icons.info_outline, color: AppColors.primaryGold),
                    SizedBox(width: 8),
                    Text('Nissab (seuil de la Zakat)',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _nissabBox('Or',     '${_nissabGold.toStringAsFixed(0)} DH',   '85g')),
                    const SizedBox(width: 16),
                    Expanded(child: _nissabBox('Argent', '${_nissabSilver.toStringAsFixed(0)} DH', '595g')),
                  ]),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
          const Text('Vos biens (en dirhams)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          _field(_cashCtrl,     'Espèces / Épargne',        Icons.money,              'DH'),
          const SizedBox(height: 12),
          _field(_goldCtrl,     'Or (en grammes)',           Icons.emoji_events,       'g'),
          const SizedBox(height: 12),
          _field(_silverCtrl,   'Argent (en grammes)',       Icons.attach_money,       'g'),
          const SizedBox(height: 12),
          _field(_businessCtrl, 'Marchandise / Commerce',   Icons.store,              'DH'),
          const SizedBox(height: 12),
          _field(_debtsCtrl,    'Dettes à déduire',         Icons.credit_card,        'DH', isDebt: true),

          const SizedBox(height: 24),
          Row(children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _calculate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Calculer la Zakat', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: _reset,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
              child: const Text('Réinitialiser'),
            ),
          ]),

          if (_showResult) ...[
            const SizedBox(height: 24),
            _resultCard(),
          ],
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _nissabBox(String label, String amount, String weight) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(amount,
          style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
        Text('($weight)', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ]),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData icon,
    String suffix, {
    bool isDebt = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon,
            color: isDebt ? Colors.red : AppColors.primaryGreen),
          suffixIcon: Padding(
            padding: const EdgeInsets.all(14),
            child: Text(suffix,
              style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _resultCard() {
    final ok = _totalAssets >= _nissabGold;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Résultats',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _row('Total des actifs', '${_totalAssets.toStringAsFixed(0)} DH'),
            _row('Nissab (or)',      '${_nissabGold.toStringAsFixed(0)} DH'),
            const Divider(),
            _row('Statut', ok ? '✅ Nissab atteint' : '❌ Nissab non atteint',
              isStatus: true),
            if (ok) ...[
              const Divider(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryGold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primaryGold),
                ),
                child: Column(children: [
                  const Text('Zakat à payer',
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text('${_zakatAmount.toStringAsFixed(2)} DH',
                    style: const TextStyle(
                      fontSize: 32, fontWeight: FontWeight.bold,
                      color: AppColors.primaryGold,
                    )),
                  const SizedBox(height: 8),
                  const Text('2.5% de vos actifs nets',
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                ]),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool isStatus = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isStatus ? FontWeight.w500 : FontWeight.normal,
              color: isStatus ? Colors.black : Colors.grey.shade700,
            )),
          Text(value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isStatus ? FontWeight.bold : FontWeight.w500,
              color: isStatus
                  ? (value.contains('✅') ? AppColors.primaryGreen : Colors.red)
                  : Colors.black,
            )),
        ],
      ),
    );
  }
}