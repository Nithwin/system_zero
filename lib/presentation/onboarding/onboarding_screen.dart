import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();

  final List<_StepDef> _steps = [];
  int _index = 0;
  bool _saving = false;

  // Inputs
  String _name = '';
  String? _gender;
  String? _ageRange;
  String? _watchFrequency;
  String? _sessionLength;
  String? _hasEscalated;
  String? _startWatchingAge;
  String? _triedBefore;
  String? _spentMoney;
  String? _lastRelapse;
  String? _religion;

  final Set<String> _motivations = <String>{};
  final Set<String> _symptoms = <String>{};

  int _personalizationPercent = 0;
  Timer? _personalizationTimer;

  @override
  void initState() {
    super.initState();
    _buildSteps();
  }

  @override
  void dispose() {
    _personalizationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _buildSteps() {
    _steps
      ..clear()
      ..addAll([
        _StepDef(
          type: _StepType.info,
          title: 'Welcome to Seed',
          subtitle: 'Unleash your potential. Leave old habits behind.',
          content: _heroOrb(size: 250),
          cta: 'Start my journey',
        ),
        _StepDef(
          type: _StepType.info,
          title: 'A science-based approach to defeat addiction for good.',
          subtitle: 'Small daily actions build momentum and confidence.',
          bullets: const [
            '41 billion hours are wasted every year globally.',
            'Enough time to build meaningful skills and projects.',
            'Your focus can be trained back step by step.',
          ],
          cta: 'Continue',
        ),
        _StepDef(
          type: _StepType.info,
          title: 'You are not alone.',
          subtitle: 'Daily check-ins with a focused community.',
          content: _bigStatCard(),
          cta: 'Continue',
        ),
        _StepDef(
          type: _StepType.info,
          title: 'Lets understand your habits.',
          subtitle: 'Your answers help us craft your recovery training.',
          cta: 'Start quiz',
        ),
        _StepDef(
          type: _StepType.single,
          title: 'Whats your gender?',
          options: const ['Male', 'Female', 'Non-binary'],
          getter: () => _gender,
          setter: (v) => _gender = v,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'What is your age range?',
          options: const ['Less than 13', '14-17', '18-24', '25-30', '31-34', '35+'],
          getter: () => _ageRange,
          setter: (v) => _ageRange = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'How often do you watch?',
          options: const [
            '3+ times a day',
            'Twice a day',
            'Once a day',
            'A few times a week',
            'Less than once a week',
          ],
          getter: () => _watchFrequency,
          setter: (v) => _watchFrequency = v,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'How long do your sessions last?',
          options: const [
            'Less than 5 minutes',
            'About 10-20 minutes',
            '30 minutes',
            '30-60 minutes',
            '1-2 hours',
            '2+ hours',
          ],
          getter: () => _sessionLength,
          setter: (v) => _sessionLength = v,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'Has the amount increased over time?',
          options: const ['Yes', 'No', 'Stayed the same'],
          getter: () => _hasEscalated,
          setter: (v) => _hasEscalated = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'When did you start watching?',
          options: const ['Before 13', '14-17', '18-24', '25-30', '31+'],
          getter: () => _startWatchingAge,
          setter: (v) => _startWatchingAge = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.multi,
          title: 'Whats your motivation behind quitting?',
          subtitle: 'Select all that apply',
          options: const [
            'Reclaim control of my life',
            'Improve relationships',
            'Increase energy',
            'Increase mental clarity',
            'Improve mental strength',
          ],
          multiGetter: () => _motivations,
          multiSetter: (v) => _motivations
            ..clear()
            ..addAll(v),
        ),
        _StepDef(
          type: _StepType.single,
          title: 'Have you tried quitting before?',
          options: const ['Never', 'Tried once', 'Tried a couple times', 'Tried many times'],
          getter: () => _triedBefore,
          setter: (v) => _triedBefore = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'Have you spent money on explicit content?',
          options: const ['Yes', 'No'],
          getter: () => _spentMoney,
          setter: (v) => _spentMoney = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'When was your last relapse?',
          subtitle: 'Please give your best approximation',
          options: const ['Just now', 'Today', 'Yesterday', '2 days ago', '3+ days ago'],
          getter: () => _lastRelapse,
          setter: (v) => _lastRelapse = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.single,
          title: 'Are you religious?',
          subtitle: 'This helps us personalize your coaching language.',
          options: const ['Muslim', 'Christian', 'Spiritual', 'Hindu', 'Agnostic', 'Buddhist', 'Other'],
          getter: () => _religion,
          setter: (v) => _religion = v,
          skippable: true,
        ),
        _StepDef(
          type: _StepType.input,
          title: 'Finally, whats your name?',
          subtitle: 'We will personalize your dashboard and commitment card.',
          inputHint: 'Enter your name',
          inputGetter: () => _name,
          inputSetter: (v) => _name = v,
        ),
        _StepDef(
          type: _StepType.loading,
          title: 'Personalizing...',
          subtitle: 'Evaluating your answers and crafting your plan',
        ),
        _StepDef(
          type: _StepType.insight,
          title: 'Your dependency score is higher than average:',
          cta: 'What it means',
        ),
        _StepDef(
          type: _StepType.multi,
          title: 'High reliance may lead to these common symptoms',
          subtitle: 'Select all that apply',
          options: const [
            'Fatigue and low energy',
            'Weakened erections',
            'Decreased libido',
            'Anxiety and stress',
            'Low to no motivation',
          ],
          multiGetter: () => _symptoms,
          multiSetter: (v) => _symptoms
            ..clear()
            ..addAll(v),
        ),
        _StepDef(
          type: _StepType.info,
          title: 'Good news. These symptoms can be reversed.',
          subtitle: 'Consistency and structure are the key.',
          content: const Icon(Icons.calendar_month_rounded, size: 140, color: Color(0xFF8BCBFF)),
          cta: 'Continue',
        ),
        _StepDef(
          type: _StepType.info,
          title: 'Quit this habit in as little as 34 days.',
          subtitle: 'Key milestones when you stay consistent.',
          bullets: const [
            'Reduced anxiety in the first month.',
            'Higher focus and stable energy by day 60.',
            'Stronger confidence and discipline by day 90.',
          ],
          cta: 'Continue',
        ),
        _StepDef(
          type: _StepType.commit,
          title: 'Lets commit.',
          subtitle: 'From this day onward, you commit to:',
          cta: 'I commit to myself',
        ),
        _StepDef(
          type: _StepType.notification,
          title: 'Increase your willpower with notification buffs',
          subtitle: 'We send practical nudges and streak reminders.',
          cta: 'Enable reminders',
        ),
        _StepDef(
          type: _StepType.rating,
          title: 'We are a small team, so a rating goes a long way',
          subtitle: 'Help others discover this app.',
          cta: 'Leave a rating',
          secondaryCta: 'Ok, I rated',
        ),
        _StepDef(
          type: _StepType.finalCard,
          title: 'Based on your answers, we built your training card.',
          cta: 'Enter dashboard',
        ),
      ]);
  }

  int get _questionCount =>
      _steps.where((s) => s.type != _StepType.info && s.type != _StepType.loading).length;

  int get _questionPosition {
    int pos = 0;
    for (int i = 0; i <= _index; i++) {
      if (_steps[i].type != _StepType.info && _steps[i].type != _StepType.loading) {
        pos++;
      }
    }
    return pos.clamp(1, _questionCount);
  }

  bool _canContinue(_StepDef step) {
    switch (step.type) {
      case _StepType.single:
        return step.skippable || (step.getter?.call() != null);
      case _StepType.multi:
        return (step.multiGetter?.call().isNotEmpty ?? false);
      case _StepType.input:
        return step.inputGetter?.call()?.trim().isNotEmpty ?? false;
      case _StepType.loading:
        return _personalizationPercent >= 100;
      default:
        return true;
    }
  }

  void _next() {
    if (_saving) return;
    final step = _steps[_index];
    if (!_canContinue(step)) return;

    if (step.type == _StepType.loading && _personalizationPercent < 100) return;

    if (_index == _steps.length - 1) {
      _finish();
      return;
    }

    setState(() => _index++);
    _controller.nextPage(duration: 350.ms, curve: Curves.easeOutCubic);

    if (_steps[_index].type == _StepType.loading) {
      _startPersonalization();
    }
  }

  void _back() {
    if (_index == 0 || _saving) return;
    setState(() => _index--);
    _controller.previousPage(duration: 300.ms, curve: Curves.easeOutCubic);
  }

  void _skip() {
    final step = _steps[_index];
    if (!step.skippable) return;
    _next();
  }

  void _startPersonalization() {
    _personalizationTimer?.cancel();
    setState(() => _personalizationPercent = 0);

    _personalizationTimer = Timer.periodic(const Duration(milliseconds: 55), (timer) {
      if (!mounted) return;
      if (_personalizationPercent >= 100) {
        timer.cancel();
      } else {
        setState(() => _personalizationPercent += 1);
      }
    });
  }

  int _ageFromRange(String? ageRange) {
    switch (ageRange) {
      case 'Less than 13':
        return 13;
      case '14-17':
        return 16;
      case '18-24':
        return 21;
      case '25-30':
        return 27;
      case '31-34':
        return 32;
      case '35+':
        return 36;
      default:
        return 24;
    }
  }

  String _mappedFrequency(String? value) {
    switch (value) {
      case '3+ times a day':
      case 'Twice a day':
        return 'Multiple times a day';
      case 'Once a day':
        return 'Daily';
      case 'A few times a week':
        return 'Several times a week';
      default:
        return 'Weekly';
    }
  }

  int _minutesWastedPerDay() {
    int base;
    switch (_sessionLength) {
      case 'Less than 5 minutes':
        base = 5;
        break;
      case 'About 10-20 minutes':
        base = 15;
        break;
      case '30 minutes':
        base = 30;
        break;
      case '30-60 minutes':
        base = 45;
        break;
      case '1-2 hours':
        base = 90;
        break;
      case '2+ hours':
        base = 140;
        break;
      default:
        base = 30;
    }

    final freq = _mappedFrequency(_watchFrequency);
    switch (freq) {
      case 'Multiple times a day':
        return base * 2;
      case 'Daily':
        return base;
      case 'Several times a week':
        return (base * 0.6).round();
      default:
        return (base * 0.3).round();
    }
  }

  double _weeklySpending() {
    if (_spentMoney != 'Yes') return 0;
    switch (_mappedFrequency(_watchFrequency)) {
      case 'Multiple times a day':
        return 40;
      case 'Daily':
        return 20;
      case 'Several times a week':
        return 12;
      default:
        return 6;
    }
  }

  Set<String> _selectedAddictions() {
    final addictions = <String>{'Pornography'};
    if ((_watchFrequency ?? '').contains('3+') || (_watchFrequency ?? '').contains('Twice')) {
      addictions.add('Masturbation / Lust');
    }
    if ((_hasEscalated ?? '').contains('Yes')) {
      addictions.add('Reels / Shorts');
    }
    return addictions;
  }

  Set<String> _selectedTriggers() {
    final set = <String>{};
    if (_motivations.contains('Increase mental clarity')) {
      set.add('Boredom');
    }
    if (_motivations.contains('Improve relationships')) {
      set.add('Loneliness');
    }
    if (_motivations.contains('Increase energy')) {
      set.add('Post-work fatigue');
    }
    if (_lastRelapse == 'Today' || _lastRelapse == 'Just now') {
      set.add('Late night isolation');
    }
    if (set.isEmpty) {
      set.add('Stress / Anxiety');
    }
    return set;
  }

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);

    try {
      await ref.read(gameServiceProvider).completeOnboarding(
            name: _name.trim().isEmpty ? 'Hunter' : _name.trim(),
            age: _ageFromRange(_ageRange),
            gender: _gender ?? 'Prefer not to say',
            occupation: 'Other',
            moralFramework: _religion ?? 'Secular / Science-Based',
            selectedAddictions: _selectedAddictions(),
            frequency: _mappedFrequency(_watchFrequency),
            minutesWastedPerDay: _minutesWastedPerDay(),
            weeklySpending: _weeklySpending(),
            triggers: _selectedTriggers(),
          );
      widget.onComplete();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save onboarding: $e')),
      );
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = _steps[_index];

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _StarfieldBackground()),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF040411), Color(0xFF03031A), Color(0xFF070734)],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                if (_index > 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: _back,
                          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: LinearProgressIndicator(
                              minHeight: 14,
                              value: _questionPosition / _questionCount,
                              color: const Color(0xFF6366F1),
                              backgroundColor: Colors.white.withOpacity(0.16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _steps.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, i) => _buildStep(_steps[i]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                  child: Column(
                    children: [
                      _PrimaryButton(
                        label: _saving && _index == _steps.length - 1
                            ? 'Saving...'
                            : (step.cta ?? (_index == _steps.length - 1 ? 'Finish' : 'Continue')),
                        enabled: _canContinue(step) && !_saving,
                        onTap: _next,
                      ),
                      if (step.skippable)
                        TextButton(
                          onPressed: _skip,
                          child: Text(
                            'Skip',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withOpacity(0.65),
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      if (step.secondaryCta != null)
                        TextButton(
                          onPressed: _next,
                          child: Text(
                            step.secondaryCta!,
                            style: GoogleFonts.outfit(
                              color: Colors.white.withOpacity(0.72),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(_StepDef step) {
    final body = switch (step.type) {
      _StepType.info => _buildInfo(step),
      _StepType.single => _buildSingle(step),
      _StepType.multi => _buildMulti(step),
      _StepType.input => _buildInput(step),
      _StepType.loading => _buildLoading(step),
      _StepType.insight => _buildInsight(step),
      _StepType.commit => _buildCommit(),
      _StepType.notification => _buildNotification(),
      _StepType.rating => _buildRating(),
      _StepType.finalCard => _buildFinalCard(),
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      child: body.animate().fadeIn(duration: 260.ms).slideY(begin: 0.03),
    );
  }

  Widget _buildTitle(String title, {String? subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 52 > MediaQuery.of(context).size.width ? 34 : 50,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: GoogleFonts.outfit(
              color: Colors.white.withOpacity(0.86),
              fontSize: 20,
              fontWeight: FontWeight.w400,
              height: 1.35,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildInfo(_StepDef step) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(step.title, subtitle: step.subtitle),
        const SizedBox(height: 20),
        if (step.content != null) Expanded(child: Center(child: step.content!)),
        if (step.bullets.isNotEmpty) ...[
          const SizedBox(height: 6),
          ...step.bullets.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(Icons.auto_awesome, color: Color(0xFF6E73FF), size: 18),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      b,
                      style: GoogleFonts.outfit(
                        color: Colors.white.withOpacity(0.92),
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        height: 1.25,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSingle(_StepDef step) {
    final selected = step.getter?.call();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(step.title, subtitle: step.subtitle),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.separated(
            itemCount: step.options.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, i) {
              final option = step.options[i];
              return _OptionButton(
                selected: option == selected,
                label: option,
                onTap: () => setState(() => step.setter?.call(option)),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMulti(_StepDef step) {
    final values = step.multiGetter?.call() ?? <String>{};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(step.title, subtitle: step.subtitle),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.separated(
            itemCount: step.options.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, i) {
              final option = step.options[i];
              final isSelected = values.contains(option);
              return _OptionButton(
                selected: isSelected,
                leading: isSelected
                    ? const Icon(Icons.check_circle, color: Colors.white)
                    : Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withOpacity(0.86), width: 2),
                        ),
                      ),
                label: option,
                onTap: () {
                  setState(() {
                    final next = Set<String>.from(values);
                    if (isSelected) {
                      next.remove(option);
                    } else {
                      next.add(option);
                    }
                    step.multiSetter?.call(next);
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInput(_StepDef step) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(step.title, subtitle: step.subtitle),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFFFA2B4), width: 2),
          ),
          child: TextField(
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 24),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: step.inputHint,
              hintStyle: GoogleFonts.outfit(color: Colors.white.withOpacity(0.45), fontSize: 20),
            ),
            onChanged: (v) => setState(() => step.inputSetter?.call(v)),
          ),
        ),
      ],
    );
  }

  Widget _buildLoading(_StepDef step) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(step.title, subtitle: '$_personalizationPercent%'),
        const SizedBox(height: 40),
        Expanded(
          child: Center(
            child: _heroOrb(size: 300),
          ),
        ),
      ],
    );
  }

  Widget _buildInsight(_StepDef step) {
    final myScore = _dependencyScore();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(step.title),
        const SizedBox(height: 26),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _scoreBar(
                  color: const Color(0xFFFF4242),
                  value: myScore,
                  label: 'You',
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _scoreBar(
                  color: const Color(0xFF58B05A),
                  value: 12,
                  label: 'Average',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommit() {
    final userName = _name.trim().isEmpty ? 'Hunter' : _name.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle('Lets commit.', subtitle: 'From this day onwards, I commit to'),
        const SizedBox(height: 18),
        _checkline('Prioritizing my mental and physical health'),
        _checkline('Staying focused and productive'),
        _checkline('Letting go of my past self'),
        _checkline('Becoming the person I want to be'),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          height: 180,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0x9907082A),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF3857FF), width: 1.6),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3752FF).withOpacity(0.28),
                blurRadius: 22,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              userName,
              style: GoogleFonts.caveat(
                color: Colors.white,
                fontSize: 56,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Your signature is not recorded',
          style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.5), fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildNotification() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle('Increase your willpower with some notification buffs'),
        const SizedBox(height: 28),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.7),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Column(
            children: [
              Text(
                'Seed Would Like to Send You Notifications',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              Text(
                'Notifications include streak reminders and motivation nudges.',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.72), fontSize: 18),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _dialogButton('Dont Allow')),
                  const SizedBox(width: 10),
                  Expanded(child: _dialogButton('Allow', active: true)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRating() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle('We are a small team, so a rating goes a long way'),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            5,
            (i) => const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Icon(Icons.star_rounded, color: Color(0xFFFFD338), size: 54),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            'Users report better confidence and focus after building streaks with daily reminders.',
            style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.92), fontSize: 18),
          ),
        ),
      ],
    );
  }

  Widget _buildFinalCard() {
    final cardName = _name.trim().isEmpty ? 'Hunter' : _name.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle('Based on your answers, we built your training card'),
        const SizedBox(height: 24),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(34),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF5413B8), Color(0xFF4B45D9)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4F43F5).withOpacity(0.34),
                  blurRadius: 26,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Origin Seed', style: GoogleFonts.outfit(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600)),
                const Spacer(),
                Text('Current Streak', style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.72), fontSize: 16)),
                Text('0 days', style: GoogleFonts.outfit(color: Colors.white, fontSize: 52, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text('Orbs Collected', style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.72), fontSize: 16)),
                Text('1', style: GoogleFonts.outfit(color: Colors.white, fontSize: 42, fontWeight: FontWeight.w700)),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: Text('Name\n$cardName', style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.86), fontSize: 14)),
                    ),
                    Expanded(
                      child: Text('Free since\nToday', textAlign: TextAlign.right, style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.86), fontSize: 14)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _scoreBar({required Color color, required int value, required String label}) {
    final clamped = value.clamp(4, 95);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text('$clamped%', style: GoogleFonts.outfit(color: color, fontSize: 56, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Container(
          height: max(120, clamped * 7.0),
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        const SizedBox(height: 14),
        Text(label, style: GoogleFonts.outfit(color: Colors.white, fontSize: 42 > MediaQuery.of(context).size.width ? 20 : 34, fontWeight: FontWeight.w700)),
      ],
    );
  }

  int _dependencyScore() {
    int score = 12;

    switch (_watchFrequency) {
      case '3+ times a day':
        score += 22;
      case 'Twice a day':
        score += 16;
      case 'Once a day':
        score += 10;
      case 'A few times a week':
        score += 6;
      default:
        score += 3;
    }

    if (_hasEscalated == 'Yes') score += 8;
    if (_triedBefore == 'Tried many times') score += 6;
    if (_lastRelapse == 'Just now' || _lastRelapse == 'Today') score += 8;

    return score.clamp(8, 90);
  }

  Widget _checkline(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.verified_rounded, color: Color(0xFF68A6FF), size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.outfit(
                color: Colors.white.withOpacity(0.93),
                fontSize: 20,
                fontWeight: FontWeight.w500,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dialogButton(String label, {bool active = false}) {
    return Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2738D8).withOpacity(0.7) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(
          color: active ? Colors.white : const Color(0xFF87A4FF),
          fontSize: 22,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _heroOrb({double size = 240}) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                const Color(0xFFBFC8FF).withOpacity(0.95),
                const Color(0xFF5762FF).withOpacity(0.92),
                const Color(0xFF0A0D3A),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6676FF).withOpacity(0.45),
                blurRadius: 90,
                spreadRadius: 20,
              ),
            ],
          ),
        ),
        Container(
          width: size * 0.72,
          height: size * 0.72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                const Color(0xFF3852FF),
                Colors.black.withOpacity(0.9),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _bigStatCard() {
    final people = 200 + _dependencyScore() * 3;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(34),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🙂', style: TextStyle(fontSize: 54)),
          const SizedBox(height: 10),
          Text(
            'Salute to the $people people that showed up today.',
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 44 > MediaQuery.of(context).size.width ? 30 : 42, fontWeight: FontWeight.w700, height: 1.05),
          ),
          const SizedBox(height: 20),
          Text(
            '$people',
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 102, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            'still going strong',
            style: GoogleFonts.outfit(color: const Color(0xFF8AB4FF), fontSize: 22, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

enum _StepType {
  info,
  single,
  multi,
  input,
  loading,
  insight,
  commit,
  notification,
  rating,
  finalCard,
}

class _StepDef {
  final _StepType type;
  final String title;
  final String? subtitle;
  final List<String> options;
  final List<String> bullets;
  final bool skippable;
  final String? cta;
  final String? secondaryCta;

  final String? Function()? getter;
  final void Function(String value)? setter;

  final Set<String> Function()? multiGetter;
  final void Function(Set<String> value)? multiSetter;

  final String? Function()? inputGetter;
  final void Function(String value)? inputSetter;
  final String? inputHint;

  final Widget? content;

  const _StepDef({
    required this.type,
    required this.title,
    this.subtitle,
    this.options = const [],
    this.bullets = const [],
    this.skippable = false,
    this.cta,
    this.secondaryCta,
    this.getter,
    this.setter,
    this.multiGetter,
    this.multiSetter,
    this.inputGetter,
    this.inputSetter,
    this.inputHint,
    this.content,
  });
}

class _OptionButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget? leading;

  const _OptionButton({
    required this.label,
    required this.selected,
    required this.onTap,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: AnimatedContainer(
          duration: 240.ms,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF7076FF), Color(0xFF2F36E2)],
            ),
            border: Border.all(
              color: selected ? Colors.white : Colors.white.withOpacity(0.08),
              width: selected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF4653FF).withOpacity(selected ? 0.38 : 0.2),
                blurRadius: selected ? 18 : 10,
                spreadRadius: selected ? 1 : 0,
              ),
            ],
          ),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onTap;

  const _PrimaryButton({required this.label, required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 74,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: enabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          disabledForegroundColor: Colors.white.withOpacity(0.4),
          disabledBackgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
          padding: EdgeInsets.zero,
        ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: enabled
                  ? const [Color(0xFF7680FF), Color(0xFF2E36E6)]
                  : [Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.12)],
            ),
            boxShadow: enabled
                ? [
                    BoxShadow(
                      color: const Color(0xFF4958FF).withOpacity(0.45),
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StarfieldBackground extends StatelessWidget {
  const _StarfieldBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _StarfieldPainter(),
    );
  }
}

class _StarfieldPainter extends CustomPainter {
  final Random _random = Random(11);

  @override
  void paint(Canvas canvas, Size size) {
    final basePaint = Paint()..color = const Color(0xFF05061C);
    canvas.drawRect(Offset.zero & size, basePaint);

    for (int i = 0; i < 190; i++) {
      final x = _random.nextDouble() * size.width;
      final y = _random.nextDouble() * size.height;
      final r = _random.nextDouble() * 1.6 + 0.2;
      final isPurple = _random.nextBool();
      final color = isPurple
          ? const Color(0xFFE28BFF).withOpacity(_random.nextDouble() * 0.6)
          : const Color(0xFF9DB7FF).withOpacity(_random.nextDouble() * 0.55);
      canvas.drawCircle(Offset(x, y), r, Paint()..color = color);
    }

    final floorRect = Rect.fromLTWH(0, size.height * 0.66, size.width, size.height * 0.34);
    canvas.drawRect(
      floorRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x002B41FF), Color(0xA0151F7A)],
        ).createShader(floorRect),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
