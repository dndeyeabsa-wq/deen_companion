// lib/presentation/screens/salawat/salawat_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/salawat/salawat_service.dart';
import '../../../services/stats/stats_service.dart';
import '../../../core/theme/app_theme.dart';

class SalawatScreen extends ConsumerStatefulWidget {
  const SalawatScreen({super.key});

  @override
  ConsumerState<SalawatScreen> createState() => _SalawatScreenState();
}

class _SalawatScreenState extends ConsumerState<SalawatScreen> with SingleTickerProviderStateMixin {
  List<Salawat> _salawat = [];
  List<Salawat> _filteredSalawat = [];
  List<String> _categories = [];
  String _selectedCategory = 'Tous';
  String _searchQuery = '';
  bool _isLoading = true;
  late TabController _tabController;
  Set<int> _favorites = {};
  Map<int, int> _counters = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadSalawat();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadSalawat() async {
    setState(() => _isLoading = true);
    try {
      final salawat = await SalawatService.getSalawat();
      setState(() {
        _salawat = salawat;
        _filteredSalawat = salawat;
        _categories = SalawatService.getCategories();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e'), backgroundColor: Colors.red),
      );
    }
  }

  void _filterSalawat() {
    setState(() {
      List<Salawat> temp = _selectedCategory == 'Tous'
          ? _salawat
          : SalawatService.filterByCategory(_selectedCategory);
      if (_searchQuery.isNotEmpty) {
        temp = SalawatService.searchSalawat(_searchQuery);
      }
      _filteredSalawat = temp;
    });
  }

  void _toggleFavorite(int id) {
    setState(() {
      if (_favorites.contains(id)) {
        _favorites.remove(id);
      } else {
        _favorites.add(id);
      }
    });
  }

  void _incrementCounter(int id) {
    setState(() {
      _counters[id] = (_counters[id] ?? 0) + 1;
      HapticFeedback.lightImpact();
    });
    
    // ============================================================
    // ENREGISTRER DANS LES STATISTIQUES
    // ============================================================
    StatsService().recordActivity(salawatCount: 1);
  }

  void _resetCounter(int id) {
    setState(() {
      _counters[id] = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salawat'),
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
            Tab(text: 'Salawat', icon: Icon(Icons.celebration)),
            Tab(text: 'Favoris', icon: Icon(Icons.bookmark)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearchDialog(),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSalawatList(),
          _buildFavoritesTab(),
        ],
      ),
    );
  }

  Widget _buildSalawatList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primaryGreen));
    }

    if (_filteredSalawat.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.celebration, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text('Aucune Salawat trouvée', style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _filteredSalawat.length,
      itemBuilder: (context, index) {
        final salawat = _filteredSalawat[index];
        final isFavorite = _favorites.contains(salawat.id);
        final count = _counters[salawat.id] ?? 0;
        return _buildSalawatCard(salawat, isFavorite, count);
      },
    );
  }

  Widget _buildSalawatCard(Salawat salawat, bool isFavorite, int count) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.primaryGold.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${salawat.id}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF8B6914)),
            ),
          ),
        ),
        title: Text(salawat.french, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16), maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(salawat.category, style: TextStyle(fontSize: 11, color: AppColors.primaryGreen, fontWeight: FontWeight.w500)),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (count > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryGold,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('$count', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            IconButton(
              icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border, color: isFavorite ? AppColors.primaryGold : AppColors.primaryGreen, size: 20),
              onPressed: () => _toggleFavorite(salawat.id),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Texte arabe
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F0E8),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Text(
                    salawat.arabic,
                    style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A2E),
                      height: 2.0,
                    ),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 12),

                // Translittération
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('TR', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          salawat.transliteration,
                          style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.grey.shade700, letterSpacing: 0.5, height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Traduction
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('FR', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(salawat.french, style: const TextStyle(fontSize: 16, color: Color(0xFF2D2D3F), height: 1.6, fontWeight: FontWeight.w500)),
                            const SizedBox(height: 4),
                            Text(salawat.translation, style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontStyle: FontStyle.italic)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Explication
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGold.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.primaryGold.withOpacity(0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.lightbulb_outline, size: 16, color: AppColors.primaryGold),
                          SizedBox(width: 8),
                          Text('Explication', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primaryGold)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(salawat.explanation, style: const TextStyle(fontSize: 14, color: Color(0xFF2D2D3F), height: 1.6)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Actions
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _incrementCounter(salawat.id),
                        icon: const Icon(Icons.add, size: 16),
                        label: Text('Réciter (${count > 0 ? count : 0})'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          side: BorderSide(color: AppColors.primaryGreen),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _resetCounter(salawat.id),
                        icon: const Icon(Icons.refresh, size: 16),
                        label: const Text('Réinitialiser'),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 10)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: '${salawat.arabic}\n${salawat.french}'));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Salawat copiée !'), duration: Duration(seconds: 1)),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 16),
                        label: const Text('Copier'),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 10)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesTab() {
    final favorites = _salawat.where((s) => _favorites.contains(s.id)).toList();
    if (favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bookmark_border, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Aucune Salawat favorite', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final salawat = favorites[index];
        final count = _counters[salawat.id] ?? 0;
        return _buildSalawatCard(salawat, true, count);
      },
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rechercher'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Mot-clé...',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) {
            setState(() {
              _searchQuery = value;
              _filterSalawat();
            });
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _searchQuery = '';
                _filterSalawat();
              });
              Navigator.pop(context);
            },
            child: const Text('Effacer'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filtrer'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = category == _selectedCategory;
              return ListTile(
                leading: isSelected
                    ? const Icon(Icons.check_circle, color: AppColors.primaryGreen)
                    : const Icon(Icons.circle_outlined),
                title: Text(category),
                onTap: () {
                  setState(() {
                    _selectedCategory = category;
                    _filterSalawat();
                  });
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedCategory = 'Tous';
                _filterSalawat();
              });
              Navigator.pop(context);
            },
            child: const Text('Tout afficher'),
          ),
        ],
      ),
    );
  }
}