import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../navigation/main_navigation_wrapper.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF020617), Color(0xFF0F172A)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Color(0xFF06B6D4), Color(0xFFA855F7)],
                  ).createShader(bounds),
                  child: Text(
                    'PARTY MAP',
                    style: GoogleFonts.inter(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: -2,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Descubre los mejores lugares de Coro',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF64748B),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 48),
                Text(
                  '¿Cuál es tu vibe hoy?',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                  children: [
                    _MoodButton(
                      mood: 'chill',
                      label: 'Chill',
                      icon: Icons.nightlight_round,
                      color: Color(0xFF6366F1),
                    ),
                    _MoodButton(
                      mood: 'rumba',
                      label: 'Rumba',
                      icon: Icons.flash_on,
                      color: Color(0xFFEF4444),
                    ),
                    _MoodButton(
                      mood: 'cultural',
                      label: 'Cultura',
                      icon: Icons.music_note,
                      color: Color(0xFF10B981),
                    ),
                    _MoodButton(
                      mood: 'gastro',
                      label: 'Gastro',
                      icon: Icons.local_cafe,
                      color: Color(0xFFF59E0B),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MoodButton extends StatelessWidget {
  final String mood;
  final String label;
  final IconData icon;
  final Color color;

  const _MoodButton({
    required this.mood,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // No guardar mood, solo navegar con mood temporal
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => MainNavigationWrapper(selectedMood: mood),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFF0F172A),
          border: Border.all(color: Color(0xFF1E293B)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}