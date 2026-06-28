# Production Mobile Implementation Plan: System Zero (Solo Leveling Recovery App)

## Overview
**System Zero** is a high-performance native mobile application built with **Flutter**, **Riverpod**, and **Drift Database**. It gamifies recovery across multiple addictions (Pornography, Masturbation/Lust, Reels/Shorts, Gaming, Smoking/Drinking, and Junk Food) using *Solo Leveling* RPG mechanics. It features an deep onboarding assessment inspired by *Seed*, real-time opportunity cost visualizers, and dual AI integration (Groq + Gemini).

---

## 1. Comprehensive Seed-Like Onboarding Assessment Flow
Before entering the System HUD, new Hunters must undergo an awakening assessment. This data feeds directly into the AI Engine to tailor daily quests and laws:

1. **Hunter Demographics**: Age, Gender, and Primary Occupation/Student status.
2. **Moral & Spiritual Framework**: Secular, Faith-based (Christian, Islamic, Vedic, etc.), or Stoic philosophy (customizes motivation quotes and CBT grounding scripts).
3. **Multi-Addiction Selection**: Checkboxes for targets: *Pornography, Masturbation/Lust, Reels/Shorts, Gaming, Smoking/Drinking, Junk Food*.
4. **Historical Intensity & Frequency**: Daily, Weekly, or Binge frequency per selected addiction.
5. **Time & Financial Burn Estimation**: Average minutes wasted per day & average weekly expenditure (for substances/gaming microtransactions).
6. **High-Risk Triggers**: Late night isolation, stress/anxiety, boredom, social media scrolling, or post-work fatigue.
7. **Relapse Definitions**: Customizing what counts as a streak reset vs. a minor slip.
8. **The "Awakening" Commitment**: Signing a digital Hunter contract pledging to level up and reclaim lost potential.

---

## 2. Opportunity Cost & Time Shadow Engine
Immediately after onboarding, the app calculates and displays the shocking historical waste metrics before unveiling the alternative future:
* **Time Wasted Matrix**: Converts estimated daily lost hours into lifetime wasted months/years.
* **Alternative Reality Equivalence**: Shows what the Hunter *could have achieved* with that wasted time:
  - *Books Read* (assuming 5 hours per book).
  - *Programming Languages / Skills Mastered* (assuming 100 hours per skill).
  - *Marathons Trained* or *Gym Workouts Completed*.
* **Financial Shadow**: Calculates compounded investment value of money spent on substances/gaming over 10 years.

---

## 3. Clean Architecture Directory Structure

```text
lib/
├── main.dart
├── core/
│   ├── theme/          # Cyberpunk HUD colors, Google Fonts (Outfit), glassmorphism
│   ├── constants/      # RPG rank thresholds (E to S Rank), stat calculation formulas
│   ├── network/        # Dio HTTP client, API interceptors, error handling
│   └── audio/          # Sound effects engine (level up, alarms, SOS chimes)
├── data/
│   ├── local/          # Drift SQL Database tables & queries
│   ├── models/         # Data models mapping Drift entities to domain entities
│   └── repositories/   # Repository implementations bridging local DB & remote APIs
├── domain/
│   ├── entities/       # Pure domain entities (Hunter, Addiction, Quest)
│   └── repositories/   # Abstract repository interfaces
└── presentation/
    ├── onboarding/     # 10-step interactive Seed awakening quiz
    ├── hud/            # Main System HUD screen (Bottom navigation & overall status)
    ├── dashboard/      # Multi-Addiction tracking matrix tiles
    ├── sos_raid/       # Real-time streaming Groq emergency SOS panic button
    ├── time_shadow/    # Opportunity cost calculator & fl_chart visualizations
    └── rules/          # Gemini AI-generated System Laws & Daily Quests screen
```

---

## 4. Drift Relational Database Schema

```dart
// Hunter Profile Table
class HunterProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get level => integer().withDefault(const Constant(1))();
  IntColumn get currentXp => integer().withDefault(const Constant(0))();
  TextColumn get rank => text().withDefault(const Constant('E'))();
  
  // RPG Stats
  IntColumn get willpower => integer().withDefault(const Constant(10))();
  IntColumn get focus => integer().withDefault(const Constant(10))();
  IntColumn get vitality => integer().withDefault(const Constant(10))();
  IntColumn get discipline => integer().withDefault(const Constant(10))();
  
  TextColumn get moralFramework => text().withDefault(const Constant('Stoic'))();
}

// Multi-Addiction Items Table
class AddictionItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()(); // e.g., "Pornography", "Reels/Shorts"
  TextColumn get iconName => text()();
  IntColumn get currentStreakSeconds => integer().withDefault(const Constant(0))();
  IntColumn get longestStreakSeconds => integer().withDefault(const Constant(0))();
  IntColumn get avgMinutesWastedPerDay => integer()();
  RealColumn get avgDailyFinancialCost => real().withDefault(const Constant(0.0))();
  DateTimeColumn get lastRelapseDate => dateTime().nullable()();
}

// Daily Quests & System Laws Table
class AIQuests extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  IntColumn get xpReward => integer()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get assignedDate => dateTime()();
}
```

---

## 5. Phased Production Roadmap

### Phase 1: Core Infrastructure & Drift DB (Days 1-3)
- [ ] Configure `pubspec.yaml` with Drift, Riverpod, Dio, and Flutter Animate.
- [ ] Set up clean architecture folders and Drift SQL tables.
- [ ] Implement local database repositories and Riverpod state providers.

### Phase 2: Seed Onboarding & Time Shadow Calculator (Days 4-6)
- [ ] Build interactive multi-step onboarding wizard gathering user demographics, moral frameworks, and addiction severity.
- [ ] Create the **Time Shadow Visualizer** computing lost hours, financial drain, and potential alternative milestones using `fl_chart`.

### Phase 3: Cyberpunk HUD & Gamification Matrix (Days 7-9)
- [ ] Develop main **Hunter HUD** featuring interactive level counters, rank badges (E to S Rank), and glowing stat grids.
- [ ] Build real-time **Multi-Addiction Matrix** with live reactive timers and check-in rewards.

### Phase 4: Dual-AI Integration (Days 10-12)
- [ ] Integrate **Groq API** for the **SOS Boss Raid Panic Button** (instant streaming CBT reframes & grounding techniques).
- [ ] Integrate **Gemini API** for personalized daily task generation, motivation quotes, and dynamic System Laws.

### Phase 5: Animations, Audio & Release Polish (Days 13-14)
- [ ] Inject `flutter_animate` particle glowing effects and level-up celebrations.
- [ ] Add synthwave audio cues and local push notifications.
- [ ] Configure automated GitHub Actions CI/CD pipeline for GitHub Releases, F-Droid, and Google Play App Bundles.
```
