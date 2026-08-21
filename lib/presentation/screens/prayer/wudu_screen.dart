// lib/presentation/screens/prayer/wudu_screen.dart
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class WuduScreen extends StatefulWidget {
  const WuduScreen({super.key});

  @override
  State<WuduScreen> createState() => _WuduScreenState();
}

class _WuduScreenState extends State<WuduScreen> {
  int _currentStep = 0;
  bool _isComplete = false;

  final List<Map<String, dynamic>> _wuduSteps = [
    {
      'step': 1,
      'title': 'L\'intention (Niyyah)',
      'arabic': 'النِّيَّةُ',
      'description': 'Faire l\'intention dans son cœur d\'accomplir les ablutions pour la prière',
      'icon': Icons.favorite, // OK
    },
    {
      'step': 2,
      'title': 'Dire "Bismillah"',
      'arabic': 'بِسْمِ اللَّهِ',
      'description': 'Dire "Au nom d\'Allah" avant de commencer',
      'icon': Icons.record_voice_over, // OK
    },
    {
      'step': 3,
      'title': 'Laver les mains',
      'arabic': 'غَسْلُ الْيَدَيْنِ',
      'description': 'Laver les mains jusqu\'aux poignets 3 fois',
      'icon': Icons.pan_tool, // OK
    },
    {
      'step': 4,
      'title': 'Se rincer la bouche',
      'arabic': 'مَضْمَضَةُ الْفَمِ',
      'description': 'Se rincer la bouche 3 fois',
      'icon': Icons.face, // OK
    },
    {
      'step': 5,
      'title': 'Se rincer le nez',
      'arabic': 'اسْتِنْشَاقُ الْأَنْفِ',
      'description': 'Aspirer de l\'eau dans le nez puis l\'expulser 3 fois',
      'icon': Icons.face_retouching_natural, // <-- CHANGÉ
    },
    {
      'step': 6,
      'title': 'Laver le visage',
      'arabic': 'غَسْلُ الْوَجْهِ',
      'description': 'Laver le visage 3 fois',
      'icon': Icons.face_retouching_natural, // OK
    },
    {
      'step': 7,
      'title': 'Laver les bras',
      'arabic': 'غَسْلُ الْيَدَيْنِ إِلَى الْمِرْفَقَيْنِ',
      'description': 'Laver les bras jusqu\'aux coudes 3 fois (droite puis gauche)',
      'icon': Icons.accessibility_new, // OK
    },
    {
      'step': 8,
      'title': 'Se frotter la tête',
      'arabic': 'مَسْحُ الرَّأْسِ',
      'description': 'Passer les mains mouillées sur toute la tête',
      'icon': Icons.face, // OK
    },
    {
      'step': 9,
      'title': 'Se frotter les oreilles',
      'arabic': 'مَسْحُ الْأُذُنَيْنِ',
      'description': 'Passer les doigts mouillés à l\'intérieur et l\'extérieur des oreilles',
      'icon': Icons.hearing, // OK
    },
    {
      'step': 10,
      'title': 'Laver les pieds',
      'arabic': 'غَسْلُ الرِّجْلَيْنِ',
      'description': 'Laver les pieds jusqu\'aux chevilles 3 fois (droite puis gauche)',
      'icon': Icons.directions_walk, // OK
    },
    {
      'step': 11,
      'title': 'Invoquer Allah',
      'arabic': 'الدُّعَاءُ',
      'description': 'Dire la Shahada après avoir terminé',
      'icon': Icons.handshake, // OK
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guide des Ablutions'),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (_currentStep > 0 || _isComplete)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                setState(() {
                  _currentStep = 0;
                  _isComplete = false;
                });
              },
            ),
        ],
      ),
      body: _isComplete ? _buildCompletionScreen() : _buildWuduSteps(),
    );
  }

  Widget _buildWuduSteps() {
    final step = _wuduSteps[_currentStep];
    
    return Column(
      children: [
        // Progress bar
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Étape ${_currentStep + 1}/${_wuduSteps.length}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '${((_currentStep / _wuduSteps.length) * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryGreen,
                    ),
                  ),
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

        // Step content
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Step number
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${step['step']}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Icon
                    Icon(
                      step['icon'],
                      size: 64,
                      color: AppColors.primaryGreen.withOpacity(0.7),
                    ),
                    const SizedBox(height: 16),

                    // Title
                    Text(
                      step['title'],
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),

                    // Arabic
                    Text(
                      step['arabic'],
                      style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 28,
                        color: AppColors.arabicText,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 16),

                    // Description
                    Text(
                      step['description'],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Navigation buttons
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (_currentStep > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _currentStep--;
                      });
                    },
                    child: const Text('Précédent'),
                  ),
                ),
              if (_currentStep > 0) const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (_currentStep < _wuduSteps.length - 1) {
                        _currentStep++;
                      } else {
                        _isComplete = true;
                      }
                    });
                  },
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
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryGold.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                size: 80,
                color: AppColors.primaryGold,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Ablutions terminées !',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'اشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّه',
              style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 28,
                color: AppColors.arabicText,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 8),
            const Text(
              'J\'atteste qu\'il n\'y a de divinité qu\'Allah',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _currentStep = 0;
                  _isComplete = false;
                });
              },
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