// lib/presentation/screens/dhikr/dhikr_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../core/theme/app_theme.dart';
import '../../../services/stats/stats_service.dart'; // <-- AJOUTER CET IMPORT

// ============ DHIKR COUNTER WITH CHANGE NOTIFIER ============

class DhikrCounter extends ChangeNotifier {
  int _count = 0;
  int _currentDhikr = 0;
  
  int get count => _count;
  int get currentDhikr => _currentDhikr;

  void increment() {
    _count++;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }

  void setDhikr(int index) {
    _currentDhikr = index;
    _count = 0;
    notifyListeners();
  }
}

// ============ PROVIDERS ============

final dhikrProvider = ChangeNotifierProvider<DhikrCounter>((ref) {
  return DhikrCounter();
});

// ============ DHIKR SCREEN ============

class DhikrScreen extends ConsumerStatefulWidget {
  const DhikrScreen({super.key});

  @override
  ConsumerState<DhikrScreen> createState() => _DhikrScreenState();
}

class _DhikrScreenState extends ConsumerState<DhikrScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dhikr & Salawat'),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: AppColors.primaryGold,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Compteur', icon: Icon(Icons.numbers)),
            Tab(text: 'Salawat', icon: Icon(Icons.celebration)),
            Tab(text: 'Du\'as', icon: Icon(Icons.handshake)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _DhikrCounterTab(
            pulseController: _pulseController,
            pulseAnimation: _pulseAnimation,
          ),
          const _SalawatTab(),
          const _DuasTab(),
        ],
      ),
    );
  }
}

// ============ DHIKR COUNTER TAB ============

class _DhikrCounterTab extends ConsumerWidget {
  final AnimationController pulseController;
  final Animation<double> pulseAnimation;

  final _dhikrs = const [
    {'text': 'سُبْحَانَ اللَّه', 'fr': 'Gloire à Allah', 'target': 33},
    {'text': 'الْحَمْدُ لِلَّه', 'fr': 'Louange à Allah', 'target': 33},
    {'text': 'اللَّهُ أَكْبَر', 'fr': 'Allah est le Plus Grand', 'target': 34},
    {'text': 'لَا إِلَٰهَ إِلَّا اللَّه', 'fr': 'Pas de divinité sauf Allah', 'target': 100},
    {'text': 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ', 'fr': 'Ô Allah, envoie Ta bénédiction sur Muhammad', 'target': 100},
  ];

  const _DhikrCounterTab({
    required this.pulseController,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dhikrState = ref.watch(dhikrProvider);
    final count = dhikrState.count;
    final currentDhikr = dhikrState.currentDhikr;
    final dhikr = _dhikrs[currentDhikr];
    final target = dhikr['target'] as int;
    final progress = (count / target).clamp(0.0, 1.0);
    final isComplete = count >= target;

    return Column(
      children: [
        // Sélecteur de dhikr
        Container(
          height: 50,
          color: Theme.of(context).cardColor,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            itemCount: _dhikrs.length,
            itemBuilder: (context, i) {
              final selected = i == currentDhikr;
              return GestureDetector(
                onTap: () {
                  ref.read(dhikrProvider.notifier).setDhikr(i);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primaryGreen : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected ? AppColors.primaryGreen : AppColors.textSecondary,
                    ),
                  ),
                  child: Text(
                    _dhikrs[i]['fr'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: selected ? Colors.white : AppColors.textSecondary,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        Expanded(
          child: GestureDetector(
            onTap: () {
              if (!isComplete) {
                HapticFeedback.lightImpact();
                pulseController.forward().then((_) => pulseController.reverse());
                ref.read(dhikrProvider.notifier).increment();
                
                // ============================================================
                // ENREGISTRER DANS LES STATISTIQUES
                // ============================================================
                StatsService().recordActivity(dhikrCount: 1);
              }
            },
            child: ScaleTransition(
              scale: pulseAnimation,
              child: Container(
                margin: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isComplete
                      ? AppColors.primaryGold.withOpacity(0.15)
                      : AppColors.primaryGreen.withOpacity(0.08),
                  border: Border.all(
                    color: isComplete ? AppColors.primaryGold : AppColors.primaryGreen,
                    width: 3,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      dhikr['text'] as String,
                      style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 36,
                        color: AppColors.arabicText,
                        height: 2,
                      ),
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      dhikr['fr'] as String,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '$count',
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w800,
                        color: isComplete ? AppColors.primaryGold : AppColors.primaryGreen,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '/ $target',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: 200,
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.grey.withOpacity(0.2),
                        color: isComplete ? AppColors.primaryGold : AppColors.primaryGreen,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    if (isComplete) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryGold.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          '✓ Complété ! بَارَكَ اللَّه فِيكَ',
                          style: TextStyle(
                            color: AppColors.primaryGold,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    ref.read(dhikrProvider.notifier).reset();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Réinitialiser'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Audio à venir'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  icon: const Icon(Icons.volume_up),
                  label: const Text('Écouter'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.touch_app, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                'Tapez sur le cercle pour incrémenter',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============ SALAWAT TAB ============

class _SalawatTab extends StatelessWidget {
  const _SalawatTab();

  final _salawat = const [
    {
      'name': 'Salawat Ibrahimiyya',
      'arabic': 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ',
      'fr': 'Ô Allah, envoie Ta bénédiction sur Muhammad et la famille de Muhammad',
      'merit': 'Récitée dans le Tashahhud',
    },
    {
      'name': 'Salawat courte',
      'arabic': 'صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ',
      'fr': 'Qu\'Allah le bénisse et lui accorde la paix',
      'merit': 'À dire dès qu\'on entend son nom',
    },
    {
      'name': 'Salawat du vendredi',
      'arabic': 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ',
      'fr': 'Ô Allah, bénis Muhammad comme Tu as béni Ibrahim',
      'merit': 'Recommandée le vendredi',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _salawat.length,
      itemBuilder: (context, i) {
        final s = _salawat[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGold.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        s['merit']!,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8B6914),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      s['name']!,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  s['arabic']!,
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 20,
                    color: AppColors.arabicText,
                    height: 1.8,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    s['fr']!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.volume_up_outlined, color: AppColors.primaryGreen),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy_outlined, color: AppColors.primaryGreen),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.share_outlined, color: AppColors.primaryGreen),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ============ DUAS TAB ============

class _DuasTab extends StatelessWidget {
  const _DuasTab();

  final _duas = const [
    {
      'title': 'Dua du matin',
      'arabic': 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ',
      'translation': 'Nous avons atteint le matin et la royauté appartient à Allah',
    },
    {
      'title': 'Dua du soir',
      'arabic': 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ',
      'translation': 'Nous avons atteint le soir et la royauté appartient à Allah',
    },
    {
      'title': 'Dua en sortant de la maison',
      'arabic': 'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ',
      'translation': 'Au nom d\'Allah, je place ma confiance en Allah',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _duas.length,
      itemBuilder: (context, i) {
        final d = _duas[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  d['title']!,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  d['arabic']!,
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 22,
                    color: AppColors.arabicText,
                    height: 1.8,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    d['translation']!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite_border, color: AppColors.primaryGreen),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.share_outlined, color: AppColors.primaryGreen),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}