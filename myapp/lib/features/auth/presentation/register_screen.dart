import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "Join Us",
              style: AppTheme.arabicStyle(fontSize: 32, isDark: isDark).copyWith(height: 1),
            ).animate().fadeIn(delay: 200.ms, duration: 600.ms).moveY(begin: 30, end: 0),
            const SizedBox(height: 8),
            Text(
              "Start your recitation journey today",
              style: TextStyle(color: isDark ? AppColors.darkSecondaryText : AppColors.lightSecondaryText),
            ).animate().fadeIn(delay: 300.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 40),
            _buildTextField("Full Name", Icons.person_outline, _nameController, isDark)
                .animate().fadeIn(delay: 400.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 20),
            _buildTextField("Email Address", Icons.email_outlined, _emailController, isDark)
                .animate().fadeIn(delay: 500.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 20),
            _buildTextField("Password", Icons.lock_outline, _passController, isDark, isPassword: true)
                .animate().fadeIn(delay: 600.ms, duration: 600.ms).moveY(begin: 20, end: 0),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBrand,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("Create Account", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ).animate().fadeIn(delay: 800.ms, duration: 600.ms).scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),
            const SizedBox(height: 40),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?"),
                  TextButton(
                    onPressed: () => context.pop(),
                    child: const Text("Sign In", style: TextStyle(color: AppColors.primaryBrand)),
                  ),
                ],
              ),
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
          ),
        ),
      ],
    );
  }
}
