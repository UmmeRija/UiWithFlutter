import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class RecitationScreen extends StatefulWidget {
  const RecitationScreen({super.key});

  @override
  State<RecitationScreen> createState() => _RecitationScreenState();
}

class _RecitationScreenState extends State<RecitationScreen> {
  bool _isRecording = false;
  bool _hifzMode = false;
  bool _showHint = false;

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });
    if (!_isRecording) {
      // Logic for after recording finishes (show results)
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Recitation"),
        actions: [
          Row(
            children: [
              const Text("Hifz Mode"),
              Switch(
                value: _hifzMode,
                activeColor: AppColors.primaryBrand,
                onChanged: (val) {
                  setState(() {
                    _hifzMode = val;
                    _showHint = false;
                  });
                },
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
              child: Stack(
                children: [
                   // Arabic Text Container
                  AnimatedOpacity(
                    duration: 400.ms,
                    opacity: (_hifzMode && !_showHint) ? 0.0 : 1.0,
                    child: Center(
                      child: Text(
                        "أَلَمْ تَرَ كَيْفَ فَعَلَ رَبُّكَ بِأَصْحَابِ الْفِيلِ",
                        textAlign: TextAlign.center,
                        style: AppTheme.arabicStyle(fontSize: 42, isDark: isDark),
                      ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1), curve: Curves.easeOutBack),
                    ),
                  ),

                  // Hifz Mode Overlay
                  if (_hifzMode && !_showHint)
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.visibility_off_outlined, size: 60, color: Colors.grey.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          Text(
                            "Recall the Ayah from memory",
                            style: TextStyle(color: Colors.grey.withOpacity(0.8)),
                          ),
                          const SizedBox(height: 32),
                          ElevatedButton.icon(
                            onPressed: () => setState(() => _showHint = true),
                            icon: const Icon(Icons.lightbulb_outline),
                            label: const Text("Show Hint"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryBrand.withOpacity(0.1),
                              foregroundColor: AppColors.primaryBrand,
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Waveform (Simulated) & Controls
          _buildRecordingSection(isDark),
        ],
      ),
    );
  }

  Widget _buildRecordingSection(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -5)),
        ],
      ),
      child: Column(
        children: [
          if (_isRecording)
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  20,
                  (index) => Container(
                    width: 4,
                    height: 10 + (index % 5) * 8.0,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBrand,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true)).scaleY(
                        begin: 0.5,
                        end: 1.5,
                        duration: Duration(milliseconds: 300 + index * 50),
                      ),
                ),
              ),
            )
          else
            const Text("Tap to start reciting"),
          
          const SizedBox(height: 30),

          GestureDetector(
            onTap: _toggleRecording,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isRecording ? Colors.red.withOpacity(0.1) : AppColors.primaryBrand.withOpacity(0.1),
                border: Border.all(
                  color: _isRecording ? Colors.red : AppColors.primaryBrand,
                  width: 3,
                ),
              ),
              child: Icon(
                _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                size: 40,
                color: _isRecording ? Colors.red : AppColors.primaryBrand,
              ),
            )
            .animate(
              key: ValueKey(_isRecording),
              onPlay: (controller) {
                if (_isRecording) controller.repeat(reverse: true);
              },
            )
            .scale(
              begin: const Offset(1, 1), 
              end: const Offset(1.08, 1.08), 
              duration: 800.ms, 
              curve: Curves.easeInOut,
            ),
          ),

          if (!_isRecording)
             Padding(
               padding: const EdgeInsets.only(top: 24),
               child: TextButton(
                onPressed: () => context.push('/results'),
                child: const Text("Analyze Recitation →"),
               ),
             ),
        ],
      ),
    );
  }
}
