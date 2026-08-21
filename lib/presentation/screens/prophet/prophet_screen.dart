// lib/presentation/screens/prophet/prophet_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:ui' as ui;
import '../../../core/theme/app_theme.dart';
import '../../../services/prophet/prophet_service.dart';

class ProphetScreen extends ConsumerStatefulWidget {
  const ProphetScreen({super.key});

  @override
  ConsumerState<ProphetScreen> createState() => _ProphetScreenState();
}

class _ProphetScreenState extends ConsumerState<ProphetScreen> 
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ProphetService _service = ProphetService();
  int _currentQuizIndex = 0;
  int _score = 0;
  bool _showResult = false;
  int? _selectedAnswer;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vie du Prophète ﷺ'),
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
            Tab(text: 'Biographie', icon: Icon(Icons.timeline)),
            Tab(text: 'Quiz', icon: Icon(Icons.quiz)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBiographyTab(),
          _buildQuizTab(),
        ],
      ),
    );
  }

  Widget _buildBiographyTab() {
    final events = _service.getEvents();
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return _buildEventCard(event);
      },
    );
  }

  Widget _buildEventCard(ProphetEvent event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              event.emoji,
              style: const TextStyle(fontSize: 32),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              event.arabic,
              style: const TextStyle(
                fontFamily: 'Amiri',
                fontSize: 16,
                color: Color(0xFF1B3A4B),
              ),
              textDirection: ui.TextDirection.rtl,
            ),
          ],
        ),
        subtitle: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primaryGold.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                event.year,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF8B6914),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                event.location,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Âge: ${event.age} ans',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.primaryGreen),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.description,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1A1A2E),
                    height: 1.8,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGold.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primaryGold.withOpacity(0.2)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.star, size: 18, color: AppColors.primaryGold),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          event.significance,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1A1A2E),
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                if (event.quranVerse != null)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F0E8),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.primaryGold.withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '📖 Verset coranique',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppColors.primaryGold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.quranVerse!,
                          style: const TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A1A2E),
                            height: 2.0,
                          ),
                          textDirection: ui.TextDirection.rtl,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                if (event.hadith != null)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.format_quote, size: 16, color: AppColors.textSecondary),
                            SizedBox(width: 8),
                            Text(
                              '📖 Hadith',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.hadith!,
                          style: const TextStyle(
                            fontSize: 15,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF2D2D3F),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                const Row(
                  children: [
                    Icon(Icons.list_alt, size: 20, color: AppColors.primaryGreen),
                    SizedBox(width: 10),
                    Text(
                      '📋 Leçons à retenir',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...event.lessons.map((lesson) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '• ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryGold,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          lesson,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1A1A2E),
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // QUIZ - CORRIGÉ AVEC SingleChildScrollView
  // ============================================================
  Widget _buildQuizTab() {
    final quizzes = _service.getQuizzes();
    
    if (_showResult) {
      return _buildQuizResult(quizzes.length);
    }

    final quiz = quizzes[_currentQuizIndex];
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentQuizIndex + 1}/${quizzes.length}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryGold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Score: $_score',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B6914),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (_currentQuizIndex + 1) / quizzes.length,
            backgroundColor: Colors.grey.shade200,
            color: AppColors.primaryGreen,
            minHeight: 6,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 20),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '📌 ${quiz.category}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryGreen,
              ),
            ),
          ),
          const SizedBox(height: 14),
          
          Text(
            quiz.question,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          
          ...quiz.options.asMap().entries.map((entry) {
            final index = entry.key;
            final option = entry.value;
            bool isSelected = _selectedAnswer == index;
            bool isCorrect = index == quiz.correctAnswer;
            bool showCorrect = _answered && isCorrect;
            bool showWrong = _answered && isSelected && !isCorrect;
            
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: _answered
                    ? showCorrect
                        ? Colors.green.shade50
                        : showWrong
                            ? Colors.red.shade50
                            : Colors.grey.shade50
                    : Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: _answered ? null : () => _selectAnswer(index),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _answered
                            ? showCorrect
                                ? Colors.green
                                : showWrong
                                    ? Colors.red
                                    : Colors.grey.shade300
                            : Colors.grey.shade300,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _answered
                                ? showCorrect
                                    ? Colors.green
                                    : showWrong
                                        ? Colors.red
                                        : Colors.grey.shade300
                                : Colors.grey.shade300,
                          ),
                          child: Center(
                            child: Text(
                              String.fromCharCode(65 + index),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: _answered
                                  ? showCorrect
                                      ? Colors.green.shade700
                                      : showWrong
                                          ? Colors.red.shade700
                                          : Color(0xFF1A1A2E)
                                  : Color(0xFF1A1A2E),
                            ),
                          ),
                        ),
                        if (_answered && showCorrect)
                          const Icon(Icons.check_circle, color: Colors.green, size: 22),
                        if (_answered && showWrong)
                          const Icon(Icons.cancel, color: Colors.red, size: 22),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          
          const SizedBox(height: 14),
          
          if (_answered)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primaryGold.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primaryGold.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.lightbulb_outline, size: 18, color: AppColors.primaryGold),
                      SizedBox(width: 8),
                      Text(
                        'Explication',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: AppColors.primaryGold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    quiz.explanation,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1A1A2E),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          
          const SizedBox(height: 16),
          
          if (_answered)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _currentQuizIndex < quizzes.length - 1 ? 'Question suivante ➜' : 'Voir les résultats 🏆',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    final quizzes = _service.getQuizzes();
    final quiz = quizzes[_currentQuizIndex];
    
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == quiz.correctAnswer) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    final quizzes = _service.getQuizzes();
    if (_currentQuizIndex < quizzes.length - 1) {
      setState(() {
        _currentQuizIndex++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      setState(() {
        _showResult = true;
      });
    }
  }

  Widget _buildQuizResult(int totalQuestions) {
    final percentage = (_score / totalQuestions * 100).round();
    String message;
    String emoji;
    Color color;

    if (percentage >= 80) {
      message = 'Excellent ! Vous maîtrisez parfaitement la vie du Prophète ﷺ !';
      emoji = '🌟';
      color = Colors.green;
    } else if (percentage >= 60) {
      message = 'Bien ! Continuez à apprendre pour devenir un expert.';
      emoji = '📚';
      color = Colors.orange;
    } else if (percentage >= 40) {
      message = 'Pas mal ! Revisitez les événements clés pour progresser.';
      emoji = '💪';
      color = Colors.blue;
    } else {
      message = 'N\'abandonnez pas ! Revoyez la biographie du Prophète ﷺ.';
      emoji = '🤲';
      color = Colors.red;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 64),
            ),
            const SizedBox(height: 16),
            Text(
              'Résultats du Quiz',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Text(
                '$_score / $totalQuestions',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2D2D3F),
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentQuizIndex = 0;
                        _score = 0;
                        _showResult = false;
                        _selectedAnswer = null;
                        _answered = false;
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Recommencer'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentQuizIndex = 0;
                        _score = 0;
                        _showResult = false;
                        _selectedAnswer = null;
                        _answered = false;
                      });
                    },
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Rejouer'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}