import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/theme_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _desiAccentSupport = true;
  double _fontSize = 24;

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionHeader("Appearance"),
          SwitchListTile(
            title: const Text("Dark Mode"),
            subtitle: const Text("Easier on the eyes for night recitation"),
            value: isDark,
            activeColor: AppColors.primaryBrand,
            onChanged: (val) => ref.read(themeProvider.notifier).toggleTheme(val),
          ),
          const SizedBox(height: 16),
          _buildSectionHeader("Recitation Engine"),
          SwitchListTile(
            title: const Text("Desi Accent Support"),
            subtitle: const Text("Optimized for South Asian pronunciation quirks"),
            value: _desiAccentSupport,
            activeColor: AppColors.primaryBrand,
            onChanged: (val) => setState(() => _desiAccentSupport = val),
          ),
          const SizedBox(height: 16),
          _buildSectionHeader("Accessibility"),
          const ListTile(
            title: Text("Arabic Font Size"),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Slider(
              value: _fontSize,
              min: 20,
              max: 60,
              activeColor: AppColors.primaryBrand,
              onChanged: (val) => setState(() => _fontSize = val),
            ),
          ),
          const SizedBox(height: 32),
          _buildSectionHeader("Account"),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text("Profile Settings"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text("Logout", style: TextStyle(color: Colors.redAccent)),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppColors.primaryBrand,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
