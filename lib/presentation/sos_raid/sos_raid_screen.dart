import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/glowing_widgets.dart';

/// SOS Boss Raid Panic Button — triggers emergency grounding scripts.
/// Will stream responses from Groq API in production.
class SosRaidScreen extends StatefulWidget {
  const SosRaidScreen({super.key});

  @override
  State<SosRaidScreen> createState() => _SosRaidScreenState();
}

class _SosRaidScreenState extends State<SosRaidScreen> with SingleTickerProviderStateMixin {
  bool _isActivated = false;
  String _streamedText = '';
  late AnimationController _pulseController;

  // Mock CBT grounding scripts — will come from Groq streaming in production
  final List<String> _groundingScripts = [
    "🔴 SYSTEM ALERT: Urge detected. Initiating emergency protocol...\n\n"
    "STEP 1: STOP. Do not touch your device further.\n\n"
    "STEP 2: Name 5 things you can SEE right now. Say them out loud.\n\n"
    "STEP 3: Name 4 things you can TOUCH. Feel their texture.\n\n"
    "STEP 4: Name 3 things you can HEAR. Focus on each sound.\n\n"
    "STEP 5: Take 3 deep breaths. Inhale for 4 seconds, hold for 7, exhale for 8.\n\n"
    "⚡ Remember: This urge will pass in 15-20 minutes. You are stronger than it.\n\n"
    "🏆 Every second you resist, your willpower stat increases. You are leveling up RIGHT NOW.",
    
    "🔴 BOSS RAID IN PROGRESS...\n\n"
    "Your brain is lying to you. The dopamine it promises is a trap.\n\n"
    "📌 FACT: The regret after relapse lasts 100x longer than the urge.\n\n"
    "🎯 DO THIS NOW:\n"
    "1. Stand up immediately\n"
    "2. Walk to a different room\n"
    "3. Splash cold water on your face\n"
    "4. Do 20 push-ups\n\n"
    "⚡ You didn't start this streak to break it. Think about future you — "
    "the version that's proud, confident, and free.\n\n"
    "🛡️ Shield holding. You're still in the fight, Hunter.",
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _activateSOS() async {
    setState(() {
      _isActivated = true;
      _streamedText = '';
    });

    // Simulate streaming text (will be replaced with Groq SSE)
    final script = _groundingScripts[Random().nextInt(_groundingScripts.length)];
    for (int i = 0; i < script.length; i++) {
      await Future.delayed(const Duration(milliseconds: 18));
      if (!mounted) return;
      setState(() => _streamedText = script.substring(0, i + 1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isActivated
          ? const Color(0xFF0D0008)
          : AppTheme.backgroundDark,
      body: SafeArea(
        child: _isActivated ? _buildActivatedView() : _buildIdleView(),
      ),
    );
  }

  Widget _buildIdleView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('SOS BOSS RAID', style: GoogleFonts.jetBrainsMono(
              color: AppTheme.systemRed, fontSize: 14, letterSpacing: 4,
            )).animate().fadeIn(),
            const SizedBox(height: 12),
            Text('Emergency Panic Button', style: GoogleFonts.outfit(
              color: AppTheme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold,
            )).animate().fadeIn(delay: 100.ms),
            const SizedBox(height: 8),
            Text(
              'Tap the button when urges hit. The System will deploy instant grounding techniques to help you survive.',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 14, height: 1.6),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 48),
            GestureDetector(
              onTap: _activateSOS,
              child: AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  final scale = 1.0 + (_pulseController.value * 0.06);
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 160, height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [AppTheme.systemRed, AppTheme.systemRed.withOpacity(0.3)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.systemRed.withOpacity(0.4 + _pulseController.value * 0.2),
                            blurRadius: 30 + _pulseController.value * 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 40),
                            const SizedBox(height: 6),
                            Text('SOS', style: GoogleFonts.outfit(
                              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold,
                            )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
            const SizedBox(height: 32),
            Text('Hold strong. You are not alone.',
              style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 13, fontStyle: FontStyle.italic),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildActivatedView() {
    return Column(
      children: [
        // Red alert header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          color: AppTheme.systemRed.withOpacity(0.15),
          child: Row(
            children: [
              Icon(Icons.shield, color: AppTheme.systemRed, size: 20)
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .fadeIn(duration: 500.ms),
              const SizedBox(width: 8),
              Text('EMERGENCY PROTOCOL ACTIVE', style: GoogleFonts.jetBrainsMono(
                color: AppTheme.systemRed, fontSize: 11, letterSpacing: 2,
              )),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => _isActivated = false),
                child: const Icon(Icons.close, color: AppTheme.textMuted, size: 20),
              ),
            ],
          ),
        ).animate().fadeIn().slideY(begin: -0.2),

        // Streamed grounding text
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: GlassCard(
              glowColor: AppTheme.systemRed,
              child: Text(
                _streamedText,
                style: GoogleFonts.outfit(
                  color: AppTheme.textPrimary, fontSize: 16, height: 1.8,
                ),
              ),
            ),
          ),
        ),

        // Bottom motivational bar
        Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => setState(() => _isActivated = false),
                  icon: const Icon(Icons.check_circle),
                  label: Text('I SURVIVED', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.neonCyan,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 800.ms),
      ],
    );
  }
}
