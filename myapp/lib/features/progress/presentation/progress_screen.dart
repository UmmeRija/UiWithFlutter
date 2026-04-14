import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text("Your Journey")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverallProgressCard(context, isDark),
            const SizedBox(height: 32),
            Text(
              "Learning Velocity",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 16),
            _buildSpeedChart(context, isDark),
            const SizedBox(height: 32),
            Text(
              "Achievements",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 16),
            _buildAchievementGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallProgressCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColors.primaryBrand.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLargeStat("1,240", "Words Read"),
              const VerticalDivider(),
              _buildLargeStat("450", "Corrected"),
              const VerticalDivider(),
              _buildLargeStat("12", "Surahs"),
            ],
          ),
          const SizedBox(height: 24),
          const LinearProgressIndicator(
            value: 0.65,
            backgroundColor: Colors.grey,
            color: AppColors.primaryBrand,
            minHeight: 8,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerRight,
            child: Text("65% of Last 30 Juz Completed", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1, end: 0);
  }

  Widget _buildLargeStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryBrand)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildSpeedChart(BuildContext context, bool isDark) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: BarChart(
        BarChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          barGroups: [
            _makeGroupData(0, 5, 10),
            _makeGroupData(1, 16, 2),
            _makeGroupData(2, 18, 5),
            _makeGroupData(3, 7, 12),
            _makeGroupData(4, 9, 8),
            _makeGroupData(5, 11, 4),
            _makeGroupData(6, 12, 3),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2) {
    return BarChartGroupData(
      barsSpace: 4,
      x: x,
      barRods: [
        BarChartRodData(toY: y1, color: AppColors.primaryBrand, width: 8),
        BarChartRodData(toY: y2, color: AppColors.errorRed.withOpacity(0.5), width: 8),
      ],
    );
  }

  Widget _buildAchievementGrid() {
    final achievements = [
      {"icon": Icons.workspace_premium, "label": "Early Bird"},
      {"icon": Icons.auto_awesome, "label": "Perfect Tajweed"},
      {"icon": Icons.bolt, "label": "Fast Reciter"},
      {"icon": Icons.favorite, "label": "Consistent"},
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: achievements.map((a) {
        return Container(
          width: 80,
          child: Column(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.primaryBrand.withOpacity(0.1),
                child: Icon(a['icon'] as IconData, color: AppColors.primaryBrand),
              ),
              const SizedBox(height: 8),
              Text(
                a['label'] as String,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11),
              ),
            ],
          ),
        );
      }).toList(),
    ).animate().fadeIn(delay: 400.ms);
  }
}
