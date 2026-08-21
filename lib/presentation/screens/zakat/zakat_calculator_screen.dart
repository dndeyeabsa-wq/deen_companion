// lib/presentation/screens/zakat/zakat_calculator_screen.dart
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});

  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  final TextEditingController _cashController = TextEditingController();
  final TextEditingController _goldController = TextEditingController();
  final TextEditingController _silverController = TextEditingController();
  final TextEditingController _businessController = TextEditingController();
  final TextEditingController _debtsController = TextEditingController();

  double _zakatAmount = 0;
  double _nissabGold = 0;
  double _nissabSilver = 0;
  bool _showResult = false;
  double _totalAssets = 0;
  double _zakatRate = 0.025; // 2.5%

  // Prix approximatifs en dirhams (à mettre à jour)
  static const double goldPricePerGram = 450; // DH/g
  static const double silverPricePerGram = 6; // DH/g

  @override
  void initState() {
    super.initState();
    _calculateNissab();
  }

  void _calculateNissab() {
    // Nissab en or (85g d'or)
    _nissabGold = 85 * goldPricePerGram;
    // Nissab en argent (595g d'argent)
    _nissabSilver = 595 * silverPricePerGram;
  }

  void _calculateZakat() {
    setState(() {
      // Récupérer les valeurs
      double cash = double.tryParse(_cashController.text) ?? 0;
      double gold = double.tryParse(_goldController.text) ?? 0;
      double silver = double.tryParse(_silverController.text) ?? 0;
      double business = double.tryParse(_businessController.text) ?? 0;
      double debts = double.tryParse(_debtsController.text) ?? 0;

      // Calculer les actifs
      double goldValue = gold * goldPricePerGram;
      double silverValue = silver * silverPricePerGram;
      _totalAssets = cash + goldValue + silverValue + business;
      
      // Soustraire les dettes
      double netAssets = _totalAssets - debts;
      
      // Vérifier si le nissab est atteint
      if (netAssets >= _nissabGold) {
        _zakatAmount = netAssets * _zakatRate;
      } else {
        _zakatAmount = 0;
      }

      _showResult = true;
    });
  }

  void _resetCalculator() {
    setState(() {
      _cashController.clear();
      _goldController.clear();
      _silverController.clear();
      _businessController.clear();
      _debtsController.clear();
      _zakatAmount = 0;
      _totalAssets = 0;
      _showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculateur de Zakat'),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Information sur le Nissab
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.info_outline, color: AppColors.primaryGold),
                        SizedBox(width: 8),
                        Text(
                          'Nissab (seuil de la Zakat)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildNissabInfo(
                            'Or',
                            _nissabGold.toStringAsFixed(0),
                            '85g',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildNissabInfo(
                            'Argent',
                            _nissabSilver.toStringAsFixed(0),
                            '595g',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Formulaire
            const Text(
              'Vos biens (en dirhams)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _buildInputField(
              controller: _cashController,
              label: 'Espèces / Épargne',
              icon: Icons.money,
              hint: '0',
            ),
            const SizedBox(height: 12),

            _buildInputField(
              controller: _goldController,
              label: 'Or (en grammes)',
              icon: Icons.emoji_events,
              hint: '0',
              isGold: true,
            ),
            const SizedBox(height: 12),

            _buildInputField(
              controller: _silverController,
              label: 'Argent (en grammes)',
              icon: Icons.attach_money,
              hint: '0',
            ),
            const SizedBox(height: 12),

            _buildInputField(
              controller: _businessController,
              label: 'Marchandise / Commerce',
              icon: Icons.store,
              hint: '0',
            ),
            const SizedBox(height: 12),

            _buildInputField(
              controller: _debtsController,
              label: 'Dettes à déduire',
              icon: Icons.credit_card,
              hint: '0',
              isDebt: true,
            ),

            const SizedBox(height: 24),

            // Boutons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calculateZakat,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Calculer la Zakat',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _resetCalculator,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  ),
                  child: const Text('Réinitialiser'),
                ),
              ],
            ),

            if (_showResult) ...[
              const SizedBox(height: 24),
              _buildResultCard(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNissabInfo(String label, String amount, String weight) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$amount DH',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryGreen,
            ),
          ),
          Text(
            '($weight)',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    bool isGold = false,
    bool isDebt = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 16),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(
            icon,
            color: isDebt ? Colors.red : AppColors.primaryGreen,
          ),
          suffixIcon: isGold || isDebt
              ? null
              : const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'DH',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    final nissabReached = _totalAssets >= _nissabGold;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Résultats',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildResultRow('Total des actifs', _totalAssets.toStringAsFixed(0)),
            _buildResultRow('Nissab (or)', _nissabGold.toStringAsFixed(0)),
            const Divider(),
            _buildResultRow(
              'Statut',
              nissabReached ? '✅ Nissab atteint' : '❌ Nissab non atteint',
              isStatus: true,
            ),
            if (nissabReached) ...[
              const Divider(),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryGold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primaryGold),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Zakat à payer',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_zakatAmount.toStringAsFixed(2)} DH',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryGold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '2.5% de vos actifs nets',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value, {bool isStatus = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isStatus ? Colors.black : Colors.grey.shade700,
              fontWeight: isStatus ? FontWeight.w500 : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isStatus ? FontWeight.bold : FontWeight.w500,
              color: isStatus
                  ? value.contains('✅')
                      ? AppColors.primaryGreen
                      : Colors.red
                  : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _cashController.dispose();
    _goldController.dispose();
    _silverController.dispose();
    _businessController.dispose();
    _debtsController.dispose();
    super.dispose();
  }
}