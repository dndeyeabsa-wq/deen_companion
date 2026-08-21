// lib/presentation/screens/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../services/stats/stats_service.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  UserStats? _stats;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() => _isLoading = true);
    final stats = await StatsService().getStats();
    setState(() {
      _stats = stats;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon parcours spirituel'),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadStats,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primaryGreen),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _ProfileHeader(stats: _stats),
                const SizedBox(height: 20),
                _StatsGrid(stats: _stats),
                const SizedBox(height: 20),
                _BadgesSection(),
                const SizedBox(height: 20),
                _SettingsSection(),
                const SizedBox(height: 20),
                // ============================================================
                // BOUTON DE TEST POUR AJOUTER DES DONNÉES
                // ============================================================
                _TestButton(stats: _stats),
                const SizedBox(height: 80),
              ],
            ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final UserStats? stats;

  const _ProfileHeader({this.stats});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.primaryGreen,
              child: const Text(
                'أخ',
                style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 24,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mon compte',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.local_fire_department, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${stats?.currentStreak ?? 0} jours consécutifs',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '🌟 Niveau : ${_getLevel(stats?.totalSalawat ?? 0)}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getLevel(int totalSalawat) {
    if (totalSalawat < 100) return 'Débutant';
    if (totalSalawat < 500) return 'Intermédiaire';
    if (totalSalawat < 1000) return 'Avancé';
    return 'Expert';
  }
}

class _StatsGrid extends StatelessWidget {
  final UserStats? stats;

  const _StatsGrid({this.stats});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'label': 'Salawat', 'value': '${stats?.totalSalawat ?? 0}', 'icon': Icons.favorite, 'color': AppColors.primaryGold},
      {'label': 'Dhikr', 'value': '${stats?.totalDhikr ?? 0}', 'icon': Icons.spa, 'color': AppColors.accentTeal},
      {'label': 'Versets', 'value': '${stats?.totalQuranVerses ?? 0}', 'icon': Icons.menu_book, 'color': AppColors.primaryGreen},
      {'label': 'Hadiths', 'value': '${stats?.totalHadithsRead ?? 0}', 'icon': Icons.format_quote, 'color': Colors.purple},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('📊 Statistiques', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.6,
          children: items.map((s) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(s['icon'] as IconData, color: s['color'] as Color, size: 24),
                    const SizedBox(width: 8),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s['value'] as String,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                        Text(s['label'] as String, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      ],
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

// ============================================================
// BADGES - CORRIGÉ
// ============================================================
class _BadgesSection extends StatelessWidget {
  final _badges = const [
    {'emoji': '🌙', 'name': 'Premier Dhikr', 'unlocked': true},
    {'emoji': '📖', 'name': 'Lecteur du Coran', 'unlocked': true},
    {'emoji': '⭐', 'name': '7 jours consécutifs', 'unlocked': true},
    {'emoji': '🕌', 'name': 'Salat parfaite', 'unlocked': false},
    {'emoji': '💎', 'name': '1000 Salawat', 'unlocked': false},
    {'emoji': '🏆', 'name': 'Maître du Dhikr', 'unlocked': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('🏅 Badges', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _badges.map((b) {
            final unlocked = b['unlocked'] as bool;
            return Container(
              width: (MediaQuery.of(context).size.width - 48) / 3,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: unlocked ? Colors.white : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: unlocked ? AppColors.primaryGreen : Colors.grey.shade300,
                  width: 1,
                ),
                boxShadow: unlocked
                    ? [
                        BoxShadow(
                          color: AppColors.primaryGreen.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    b['emoji'] as String,
                    style: TextStyle(
                      fontSize: 26,
                      color: unlocked ? null : Colors.grey.shade400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    b['name'] as String,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: unlocked ? AppColors.textPrimary : AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (!unlocked) ...[
                    const SizedBox(height: 2),
                    Icon(
                      Icons.lock_outline,
                      size: 12,
                      color: AppColors.textSecondary.withOpacity(0.5),
                    ),
                  ],
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SettingsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('⚙️ Paramètres', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text('Notifications de prière'),
                trailing: Switch(value: true, onChanged: (_) {}),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.language_outlined),
                title: const Text('Langue'),
                trailing: const Text('Français'),
                onTap: () {},
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: const Text('Ville (horaires)'),
                trailing: const Text('Thiès'),
                onTap: () {},
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.calculate_outlined),
                title: const Text('Méthode de calcul'),
                trailing: const Text('MWL'),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================
// BOUTON DE TEST POUR AJOUTER DES DONNÉES
// ============================================================
class _TestButton extends StatelessWidget {
  final UserStats? stats;

  const _TestButton({this.stats});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.primaryGold.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGold,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ajouter des données test',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Ajoute 10 Salawat, 5 Dhikr, 3 Versets et 2 Hadiths',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await StatsService().recordActivity(
                        salawatCount: 10,
                        dhikrCount: 5,
                        quranVerses: 3,
                        hadithsRead: 2,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('📊 Données test ajoutées !'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      // Recharger les stats (si la page est Stateful)
                      if (context.mounted) {
                        // Forcer le rechargement
                        final screen = context.findAncestorStateOfType<_ProfileScreenState>();
                        screen?._loadStats();
                      }
                    },
                    icon: const Icon(Icons.play_arrow, size: 18),
                    label: const Text('Tester maintenant'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    await StatsService().recordActivity(
                      salawatCount: 50,
                      dhikrCount: 30,
                      quranVerses: 10,
                      hadithsRead: 5,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('📊 +50 Salawat, +30 Dhikr !'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    if (context.mounted) {
                      final screen = context.findAncestorStateOfType<_ProfileScreenState>();
                      screen?._loadStats();
                    }
                  },
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                  label: const Text('+50'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '💡 Les données seront sauvegardées dans votre historique',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade500,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}