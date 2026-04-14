import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryBrand, width: 2),
                ),
                child: const Icon(Icons.menu_book_rounded, color: AppColors.primaryBrand, size: 50),
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
            const SizedBox(height: 40),
            Text(
              "Welcome Back",
              style: AppTheme.arabicStyle(fontSize: 32, isDark: isDark).copyWith(height: 1),
            ).animate().fadeIn(delay: 200.ms, duration: 600.ms).moveY(begin: 30, end: 0),
            const SizedBox(height: 8),
            Text(
              "Sign in to continue your journey",
              style: TextStyle(color: isDark ? AppColors.darkSecondaryText : AppColors.lightSecondaryText),
            ).animate().fadeIn(delay: 300.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 40),
            _buildTextField("Email Address", Icons.email_outlined, _emailController, isDark)
                .animate().fadeIn(delay: 400.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 20),
            _buildTextField("Password", Icons.lock_outline, _passController, isDark, isPassword: true)
                .animate().fadeIn(delay: 500.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text("Forgot Password?", style: TextStyle(color: AppColors.primaryBrand)),
              ).animate().fadeIn(delay: 600.ms),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBrand,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("Sign In", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ).animate().fadeIn(delay: 700.ms, duration: 600.ms).scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey.withOpacity(0.3))),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text("OR", style: TextStyle(color: Colors.grey)),
                ),
                Expanded(child: Divider(color: Colors.grey.withOpacity(0.3))),
              ],
            ).animate().fadeIn(delay: 800.ms),
            const SizedBox(height: 30),
            _socialButton("Continue with Google", Icons.g_mobiledata_rounded, isDark)
                .animate().fadeIn(delay: 900.ms, duration: 600.ms).moveY(begin: 10, end: 0),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account?"),
                TextButton(
                  onPressed: () => context.push('/register'),
                  child: const Text("Sign Up", style: TextStyle(color: AppColors.primaryBrand)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, TextEditingController controller, bool isDark, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.primaryBrand),
            filled: true,
            fillColor: isDark ? AppColors.darkSurface : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.1)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _socialButton(String label, IconData icon, bool isDark) {
    return OutlinedButton.icon(
      onPressed: () => context.go('/home'),
      icon: Icon(icon, size: 28),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(color: isDark ? Colors.white24 : Colors.black12),
      ),
    );
  }
}
