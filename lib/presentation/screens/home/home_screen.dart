import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _PrayerTimeBanner(),
                const SizedBox(height: 16),
                _DailyVerseCard(),
                const SizedBox(height: 16),
                _QuickActionsGrid(),
                const SizedBox(height: 16),
                _DailyChallengeCard(),
                const SizedBox(height: 16),
                _IslamicCalendarCard(),
                const SizedBox(height: 16),
                _HadithOfTheDayCard(),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Bonjour'
        : hour < 18
            ? 'Bon après-midi'
            : 'Bonsoir';

    return SliverAppBar(
      expandedHeight: 140,
      pinned: true,
      backgroundColor: AppColors.primaryGreen,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Deen Companion',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primaryGreen, Color(0xFF0D3B26)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 56, top: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$greeting 👋',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const Text(
                  'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
                  style: TextStyle(
                    fontFamily: 'Amiri',
                    color: AppColors.primaryGold,
                    fontSize: 18,
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PrayerTimeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Prochaine prière',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Asr',
                    style: TextStyle(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.access_time, color: AppColors.primaryGold, size: 32),
                const SizedBox(width: 8),
                Text(
                  '15:47',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  'dans 1h 23min',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['Fajr\n05:12', 'Dhuhr\n13:15', 'Asr\n15:47', 'Maghrib\n19:30', 'Isha\n21:00']
                  .map((s) {
                final parts = s.split('\n');
                return Column(
                  children: [
                    Text(parts[0], style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                    Text(parts[1], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyVerseCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.deepBlue.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                const Icon(Icons.menu_book, color: AppColors.primaryGold, size: 20),
                const SizedBox(width: 8),
                Text('Verset du jour', style: Theme.of(context).textTheme.titleLarge),
                const Spacer(),
                Text('Al-Fatiha : 1', style: Theme.of(context).textTheme.labelMedium),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
              style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 28,
                color: AppColors.arabicText,
                height: 2,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 8),
            Text(
              'Au nom d\'Allah, le Tout Miséricordieux, le Très Miséricordieux',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  final _actions = const [
    {'icon': Icons.menu_book_outlined, 'label': 'Coran', 'route': '/quran'},
    {'icon': Icons.format_quote_outlined, 'label': 'Hadiths', 'route': '/hadith'},
    {'icon': Icons.celebration_outlined, 'label': 'Salawat', 'route': '/salawat'}, // <-- CORRIGÉ
    {'icon': Icons.favorite_border, 'label': 'Dhikr', 'route': '/dhikr'},
    {'icon': Icons.calculate_outlined, 'label': 'Zakat', 'route': '/zakat'},
    {'icon': Icons.emoji_events_outlined, 'label': 'Défis', 'route': '/profile'},

    {'icon': Icons.spa_outlined, 'label': 'Tassawouf', 'route': '/tassawouf'},
        
    {'icon': Icons.calendar_month, 'label': 'Calendrier', 'route': '/calendar'},
    // Dans home_screen.dart
{'icon': Icons.history_edu_outlined, 'label': 'Prophète', 'route': '/prophet'},
  ];

  const _QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Accès rapide', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: _actions.map((action) {
            return Card(
              child: InkWell(
                onTap: () {
                  final route = action['route'] as String;
                  context.push(route);
                },
                borderRadius: BorderRadius.circular(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      action['icon'] as IconData,
                      color: AppColors.primaryGreen,
                      size: 28,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      action['label'] as String,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _DailyChallengeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.primaryGold.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryGold,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.emoji_events, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Défi du jour', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  const Text('Récite 100 fois Salawat sur le Prophète ﷺ'),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.43,
                    backgroundColor: AppColors.primaryGold.withOpacity(0.2),
                    color: AppColors.primaryGold,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 4),
                  Text('43 / 100', style: Theme.of(context).textTheme.labelMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IslamicCalendarCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calendar_month, color: AppColors.primaryGreen),
                const SizedBox(width: 8),
                Text('Calendrier islamique', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 12),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: AppColors.primaryGreen,
                child: Text('V', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              title: Text('Salawat du vendredi'),
              subtitle: Text('Aujourd\'hui • Acte recommandé'),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class _HadithOfTheDayCard extends StatelessWidget {
  const _HadithOfTheDayCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.primaryGreen.withOpacity(0.05),
      child: InkWell(
        onTap: () {
          context.push('/hadith');
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGold.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.format_quote,
                      color: AppColors.primaryGold,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Hadith du jour',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      context.push('/hadith');
                    },
                    child: const Text('Voir tous'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ',
                style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 22,
                  color: AppColors.arabicText,
                  height: 1.8,
                ),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '« Les actes ne valent que par les intentions »',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: AppColors.primaryGreen,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.bookmark_outline,
                    size: 14,
                    color: AppColors.primaryGold,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '40 Hadiths d\'An-Nawawi • N°1',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}