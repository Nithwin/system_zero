import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/glowing_widgets.dart';
import '../../core/constants/rpg_constants.dart';
import '../../providers.dart';

/// The full onboarding assessment inspired by the Seed app.
/// Collects demographics, moral framework, addiction selection,
/// frequency, time/financial waste, triggers, and relapse definitions.
/// Persists all data to Drift DB via GameService on completion.
class OnboardingScreen extends ConsumerStatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 8;
  bool _isSaving = false;

  // Collected data
  String _hunterName = '';
  String? _gender;
  int _age = 20;
  String? _occupation;
  String _moralFramework = 'Stoic';
  final Set<String> _selectedAddictions = {};
  String _frequency = 'Daily';
  int _minutesWastedPerDay = 60;
  double _weeklySpending = 0;
  final Set<String> _selectedTriggers = {};

  final List<String> _genders = ['Male', 'Female', 'Non-Binary', 'Prefer Not to Say'];
  final List<String> _occupations = ['Student', 'Working Professional', 'Self-Employed', 'Unemployed', 'Other'];
  final List<String> _frameworks = ['Stoic', 'Secular / Science-Based', 'Christian', 'Islamic', 'Hindu / Vedic', 'Buddhist', 'Other'];
  final List<String> _frequencies = ['Multiple times a day', 'Daily', 'Several times a week', 'Weekly', 'Binge episodes'];
  final List<String> _triggers = [
    'Late night isolation',
    'Stress / Anxiety',
    'Boredom',
    'Social media scrolling',
    'Post-work fatigue',
    'Loneliness',
    'After arguments',
    'Weekends / Free time',
  ];

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(duration: 400.ms, curve: Curves.easeInOut);
    } else {
      _saveAndComplete();
    }
  }

  Future<void> _saveAndComplete() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    try {
      final gameService = ref.read(gameServiceProvider);
      await gameService.completeOnboarding(
        name: _hunterName,
        age: _age,
        gender: _gender ?? 'Prefer Not to Say',
        occupation: _occupation ?? 'Other',
        moralFramework: _moralFramework,
        selectedAddictions: _selectedAddictions,
        frequency: _frequency,
        minutesWastedPerDay: _minutesWastedPerDay,
        weeklySpending: _weeklySpending,
        triggers: _selectedTriggers,
      );
      widget.onComplete();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving: $e'), backgroundColor: AppTheme.systemRed),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(duration: 400.ms, curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  if (_currentPage > 0)
                    GestureDetector(
                      onTap: _prevPage,
                      child: const Icon(Icons.arrow_back_ios, color: AppTheme.textMuted, size: 20),
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: NeonProgressBar(
                      progress: (_currentPage + 1) / _totalPages,
                      color: AppTheme.neonCyan,
                      height: 4,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_currentPage + 1}/$_totalPages',
                    style: GoogleFonts.jetBrainsMono(color: AppTheme.textMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
            // Pages
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (page) => setState(() => _currentPage = page),
                children: [
                  _buildWelcomePage(),
                  _buildNameAgePage(),
                  _buildGenderPage(),
                  _buildOccupationPage(),
                  _buildMoralFrameworkPage(),
                  _buildAddictionSelectionPage(),
                  _buildFrequencyAndWastePage(),
                  _buildTriggersAndCommitPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageWrapper({required String title, required String subtitle, required Widget content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(title, style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 28, fontWeight: FontWeight.bold))
              .animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),
          const SizedBox(height: 8),
          Text(subtitle, style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 15))
              .animate().fadeIn(duration: 400.ms, delay: 100.ms),
          const SizedBox(height: 32),
          Expanded(child: content),
        ],
      ),
    );
  }

  Widget _buildContinueButton({bool enabled = true}) {
    final isLastPage = _currentPage == _totalPages - 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: (enabled && !_isSaving) ? _nextPage : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: (enabled && !_isSaving) ? AppTheme.neonCyan : AppTheme.surfaceCard,
            foregroundColor: (enabled && !_isSaving) ? Colors.black : AppTheme.textMuted,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: _isSaving && isLastPage
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
              : Text(
                  isLastPage ? 'BEGIN AWAKENING' : 'CONTINUE',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.2),
                ),
        ),
      ).animate().fadeIn(duration: 300.ms, delay: 200.ms),
    );
  }

  // ─── Page 0: Welcome ───
  Widget _buildWelcomePage() {
    return _buildPageWrapper(
      title: '[ SYSTEM INITIALIZING ]',
      subtitle: 'A new awakening has been detected. You have been chosen as a Hunter.',
      content: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 120, height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.neonCyan, width: 2),
                      boxShadow: [BoxShadow(color: AppTheme.neonCyan.withOpacity(0.3), blurRadius: 30, spreadRadius: 5)],
                    ),
                    child: const Icon(Icons.flash_on, color: AppTheme.neonCyan, size: 56),
                  ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 24),
                  Text('SYSTEM ZERO', style: GoogleFonts.outfit(
                    color: AppTheme.neonCyan, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: 4,
                  )).animate().fadeIn(delay: 300.ms),
                  const SizedBox(height: 8),
                  Text('Multi-Addiction Recovery Engine', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.textMuted, fontSize: 13,
                  )).animate().fadeIn(delay: 500.ms),
                ],
              ),
            ),
          ),
          _buildContinueButton(),
        ],
      ),
    );
  }

  // ─── Page 1: Name & Age ───
  Widget _buildNameAgePage() {
    return _buildPageWrapper(
      title: 'Hunter Identity',
      subtitle: 'What should the System call you?',
      content: Column(
        children: [
          GlassCard(
            child: TextField(
              onChanged: (val) => setState(() => _hunterName = val),
              style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 18),
              decoration: InputDecoration(
                hintText: 'Enter your Hunter name...',
                hintStyle: GoogleFonts.outfit(color: AppTheme.textMuted.withOpacity(0.5)),
                border: InputBorder.none,
                prefixIcon: const Icon(Icons.person_outline, color: AppTheme.neonCyan),
              ),
            ),
          ),
          const SizedBox(height: 24),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Age: $_age', style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 16)),
                Slider(
                  value: _age.toDouble(),
                  min: 13, max: 60,
                  activeColor: AppTheme.neonCyan,
                  inactiveColor: AppTheme.textMuted.withOpacity(0.2),
                  onChanged: (val) => setState(() => _age = val.round()),
                ),
              ],
            ),
          ),
          const Spacer(),
          _buildContinueButton(enabled: _hunterName.trim().isNotEmpty),
        ],
      ),
    );
  }

  // ─── Page 2: Gender ───
  Widget _buildGenderPage() {
    return _buildPageWrapper(
      title: 'Hunter Profile',
      subtitle: 'Select your identity.',
      content: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: _genders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final selected = _gender == _genders[i];
                return GestureDetector(
                  onTap: () => setState(() => _gender = _genders[i]),
                  child: GlassCard(
                    glowColor: selected ? AppTheme.neonCyan : Colors.transparent,
                    child: Row(
                      children: [
                        Icon(
                          selected ? Icons.radio_button_checked : Icons.radio_button_off,
                          color: selected ? AppTheme.neonCyan : AppTheme.textMuted,
                        ),
                        const SizedBox(width: 12),
                        Text(_genders[i], style: GoogleFonts.outfit(
                          color: selected ? AppTheme.textPrimary : AppTheme.textMuted, fontSize: 16,
                        )),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: (100 * i).ms).slideX(begin: 0.05);
              },
            ),
          ),
          _buildContinueButton(enabled: _gender != null),
        ],
      ),
    );
  }

  // ─── Page 3: Occupation ───
  Widget _buildOccupationPage() {
    return _buildPageWrapper(
      title: 'Current Status',
      subtitle: 'What do you do in the real world?',
      content: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: _occupations.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final selected = _occupation == _occupations[i];
                return GestureDetector(
                  onTap: () => setState(() => _occupation = _occupations[i]),
                  child: GlassCard(
                    glowColor: selected ? AppTheme.neonPurple : Colors.transparent,
                    child: Row(
                      children: [
                        Icon(
                          selected ? Icons.check_circle : Icons.circle_outlined,
                          color: selected ? AppTheme.neonPurple : AppTheme.textMuted,
                        ),
                        const SizedBox(width: 12),
                        Text(_occupations[i], style: GoogleFonts.outfit(
                          color: selected ? AppTheme.textPrimary : AppTheme.textMuted, fontSize: 16,
                        )),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: (100 * i).ms).slideX(begin: 0.05);
              },
            ),
          ),
          _buildContinueButton(enabled: _occupation != null),
        ],
      ),
    );
  }

  // ─── Page 4: Moral / Spiritual Framework ───
  Widget _buildMoralFrameworkPage() {
    return _buildPageWrapper(
      title: 'Guiding Philosophy',
      subtitle: 'This shapes your motivation quotes and recovery path.',
      content: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: _frameworks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final selected = _moralFramework == _frameworks[i];
                return GestureDetector(
                  onTap: () => setState(() => _moralFramework = _frameworks[i]),
                  child: GlassCard(
                    glowColor: selected ? AppTheme.neonCyan : Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Icon(
                          selected ? Icons.radio_button_checked : Icons.radio_button_off,
                          color: selected ? AppTheme.neonCyan : AppTheme.textMuted, size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(_frameworks[i], style: GoogleFonts.outfit(
                          color: selected ? AppTheme.textPrimary : AppTheme.textMuted, fontSize: 15,
                        )),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: (80 * i).ms);
              },
            ),
          ),
          _buildContinueButton(),
        ],
      ),
    );
  }

  // ─── Page 5: Addiction Selection ───
  Widget _buildAddictionSelectionPage() {
    final icons = {
      'Pornography': Icons.visibility_off,
      'Masturbation / Lust': Icons.favorite_border,
      'Reels / Shorts': Icons.ondemand_video,
      'Gaming': Icons.sports_esports,
      'Smoking / Drinking': Icons.smoking_rooms,
      'Junk Food': Icons.fastfood,
    };

    return _buildPageWrapper(
      title: 'Select Your Battles',
      subtitle: 'Which addictions are you fighting? Select all that apply.',
      content: Column(
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, childAspectRatio: 1.4,
                crossAxisSpacing: 12, mainAxisSpacing: 12,
              ),
              itemCount: RpgConstants.defaultAddictions.length,
              itemBuilder: (_, i) {
                final name = RpgConstants.defaultAddictions[i];
                final selected = _selectedAddictions.contains(name);
                return GestureDetector(
                  onTap: () => setState(() {
                    if (selected) {
                      _selectedAddictions.remove(name);
                    } else {
                      _selectedAddictions.add(name);
                    }
                  }),
                  child: GlassCard(
                    glowColor: selected ? AppTheme.systemRed : Colors.transparent,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icons[name] ?? Icons.block, size: 32,
                          color: selected ? AppTheme.systemRed : AppTheme.textMuted),
                        const SizedBox(height: 8),
                        Text(name, textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color: selected ? AppTheme.textPrimary : AppTheme.textMuted,
                            fontSize: 13, fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().scale(
                  duration: 200.ms,
                  begin: selected ? const Offset(1.0, 1.0) : const Offset(0.95, 0.95),
                  end: const Offset(1.0, 1.0),
                );
              },
            ),
          ),
          _buildContinueButton(enabled: _selectedAddictions.isNotEmpty),
        ],
      ),
    );
  }

  // ─── Page 6: Frequency & Waste ───
  Widget _buildFrequencyAndWastePage() {
    return _buildPageWrapper(
      title: 'Assess the Damage',
      subtitle: 'Be honest — this data powers your recovery AI.',
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('How often do you relapse?', style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 16)),
            const SizedBox(height: 12),
            ..._frequencies.map((f) {
              final selected = _frequency == f;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _frequency = f),
                  child: GlassCard(
                    glowColor: selected ? AppTheme.neonCyan : Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Icon(selected ? Icons.check_circle : Icons.circle_outlined,
                          color: selected ? AppTheme.neonCyan : AppTheme.textMuted, size: 20),
                        const SizedBox(width: 12),
                        Text(f, style: GoogleFonts.outfit(color: selected ? AppTheme.textPrimary : AppTheme.textMuted, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Minutes wasted per day: $_minutesWastedPerDay', style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 14)),
                  Slider(
                    value: _minutesWastedPerDay.toDouble(), min: 10, max: 300,
                    activeColor: AppTheme.systemRed,
                    inactiveColor: AppTheme.textMuted.withOpacity(0.2),
                    onChanged: (v) => setState(() => _minutesWastedPerDay = v.round()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Weekly spending on habits: \$${_weeklySpending.toStringAsFixed(0)}',
                    style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 14)),
                  Slider(
                    value: _weeklySpending, min: 0, max: 500,
                    activeColor: AppTheme.neonPurple,
                    inactiveColor: AppTheme.textMuted.withOpacity(0.2),
                    onChanged: (v) => setState(() => _weeklySpending = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildContinueButton(),
          ],
        ),
      ),
    );
  }

  // ─── Page 7: Triggers & Commit ───
  Widget _buildTriggersAndCommitPage() {
    return _buildPageWrapper(
      title: 'Know Your Enemy',
      subtitle: 'Select your high-risk triggers. Then sign your Hunter contract.',
      content: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: _triggers.map((t) {
                    final selected = _selectedTriggers.contains(t);
                    return GestureDetector(
                      onTap: () => setState(() {
                        if (selected) {
                          _selectedTriggers.remove(t);
                        } else {
                          _selectedTriggers.add(t);
                        }
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: selected ? AppTheme.systemRed.withOpacity(0.2) : AppTheme.surfaceCard,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selected ? AppTheme.systemRed : AppTheme.textMuted.withOpacity(0.2),
                          ),
                        ),
                        child: Text(t, style: GoogleFonts.outfit(
                          color: selected ? AppTheme.systemRed : AppTheme.textMuted, fontSize: 13,
                        )),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),
                GlassCard(
                  glowColor: AppTheme.neonCyan,
                  child: Column(
                    children: [
                      const Icon(Icons.assignment_turned_in, color: AppTheme.neonCyan, size: 40),
                      const SizedBox(height: 12),
                      Text(
                        '"I, ${_hunterName.isNotEmpty ? _hunterName : 'Hunter'}, pledge to level up and reclaim my potential. '
                        'The System has awakened. There is no turning back."',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: AppTheme.textPrimary, fontSize: 14, fontStyle: FontStyle.italic, height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _buildContinueButton(enabled: _selectedTriggers.isNotEmpty),
        ],
      ),
    );
  }
}
