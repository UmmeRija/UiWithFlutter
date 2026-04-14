import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  final List<Map<String, dynamic>> words = const [
    {"word": "أَلَمْ", "isCorrect": true, "rule": ""},
    {"word": "تَرَ", "isCorrect": true, "rule": ""},
    {"word": "كَيْفَ", "isCorrect": true, "rule": ""},
    {"word": "فَعَلَ", "isCorrect": true, "rule": ""},
    {"word": "رَبُّكَ", "isCorrect": false, "rule": "Makhraj (Heavy R)", "feedback": "You pronounced 'Rabbuka' too light. The 'Ra' with a Fatha should be heavy (Mufakham)."},
    {"word": "بِأَصْحَابِ", "isCorrect": true, "rule": ""},
    {"word": "الْفِيلِ", "isCorrect": true, "rule": ""},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text("Recitation Analysis")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildScoreCard(context),
            const SizedBox(height: 40),
            Text(
              "Tap on words to see feedback",
              style: TextStyle(color: Colors.grey.withOpacity(0.8), fontSize: 13),
            ),
            const SizedBox(height: 20),
            
            // Text Breakdown
            Directionality(
              textDirection: TextDirection.rtl,
              child: Wrap(
                spacing: 12,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: words.map((w) => _buildWordItem(context, w, isDark)).toList(),
              ),
            ),
            
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBrand,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("Try Again"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primaryBrand.withOpacity(0.1),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColors.primaryBrand.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          const Text("Overall Score", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
            "85%",
            style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primaryBrand),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStatItem("Accuracy", "90%"),
              const SizedBox(width: 24),
              _buildStatItem("Tajweed", "78%"),
              const SizedBox(width: 24),
              _buildStatItem("Fluency", "88%"),
            ],
          ),
        ],
      ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildWordItem(BuildContext context, Map<String, dynamic> word, bool isDark) {
    final bool isCorrect = word['isCorrect'];

    return InkWell(
      onTap: () {
        if (!isCorrect) {
          _showFeedbackDialog(context, word, isDark);
        }
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isCorrect 
              ? AppColors.successGreen.withOpacity(0.1) 
              : AppColors.errorRed.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isCorrect ? AppColors.successGreen : AppColors.errorRed,
            width: 1.5,
          ),
        ),
        child: Text(
          word['word'],
          style: AppTheme.arabicStyle(fontSize: 32, isDark: isDark).copyWith(
            color: isCorrect ? AppColors.successGreen : AppColors.errorRed,
            height: 1.2,
          ),
        ),
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  void _showFeedbackDialog(BuildContext context, Map<String, dynamic> word, bool isDark) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: Row(
          children: [
            const Icon(Icons.school_rounded, color: AppColors.primaryBrand),
            const SizedBox(width: 12),
            const Text("Teacher's Feedback"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                word['word'],
                style: AppTheme.arabicStyle(fontSize: 40, isDark: isDark),
              ),
            ),
            const Divider(height: 32),
            Text(
              "Rule: ${word['rule']}",
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBrand),
            ),
            const SizedBox(height: 8),
            Text(word['feedback'] ?? ""),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(Icons.volume_up, color: AppColors.primaryBrand),
                  const SizedBox(width: 12),
                  const Text("Listen to proper pronunciation"),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.play_circle_fill, size: 32, color: AppColors.primaryBrand),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Got it!"),
          ),
        ],
      ),
    );
  }
}
