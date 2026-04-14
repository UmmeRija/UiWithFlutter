import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Placeholder (Using an Icon for now)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryBrand, width: 2),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                size: 80,
                color: AppColors.primaryBrand,
              ),
            )
                .animate(onPlay: (controller) => controller.repeat())
                .fadeIn(duration: 800.ms)
                .scale(delay: 200.ms, duration: 600.ms, curve: Curves.elasticOut)
                .rotate(delay: 200.ms, duration: 800.ms, begin: -0.5, end: 0)
                .shimmer(delay: 1500.ms, duration: 1500.ms)
                .shake(delay: 3000.ms, duration: 500.ms),
            
            const SizedBox(height: 24),
            
            Text(
              "QuranCheck AI",
              style: AppTheme.arabicStyle(fontSize: 32, isDark: true).copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ).animate().fadeIn(delay: 1200.ms, duration: 800.ms).moveY(begin: 30, end: 0, curve: Curves.easeOutQuad),
            
            const SizedBox(height: 8),
            
            Text(
              "Your AI Recitation Teacher",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.darkSecondaryText,
                    letterSpacing: 4,
                  ),
            ).animate().fadeIn(delay: 1800.ms, duration: 800.ms).moveY(begin: 10, end: 0),
          ],
        ),
      ),
    );
  }
}
