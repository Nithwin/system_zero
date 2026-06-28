import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../data/local/app_database.dart';
import '../core/constants/rpg_constants.dart';

/// Singleton database provider
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

/// Hunter profile stream — reactively updates the entire UI
final hunterProfileProvider = StreamProvider<HunterProfile?>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchHunterProfile();
});

/// Tracked addictions stream — live streak data
final trackedAddictionsProvider = StreamProvider<List<AddictionItem>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchTrackedAddictions();
});

/// Daily quests stream
final dailyQuestsProvider = StreamProvider<List<AIQuest>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchTodayQuests();
});

/// Onboarding completed state — derived from hunter profile
final isOnboardingCompletedProvider = FutureProvider<bool>((ref) async {
  final db = ref.watch(databaseProvider);
  final profile = await db.getHunterProfile();
  return profile?.isOnboardingCompleted ?? false;
});

/// Service class for game logic operations
class GameService {
  final AppDatabase db;

  GameService(this.db);

  /// Save onboarding data and create initial addiction trackers
  Future<void> completeOnboarding({
    required String name,
    required int age,
    required String gender,
    required String occupation,
    required String moralFramework,
    required Set<String> selectedAddictions,
    required String frequency,
    required int minutesWastedPerDay,
    required double weeklySpending,
    required Set<String> triggers,
  }) async {
    // Create or update hunter profile
    final profile = await db.getHunterProfile();
    if (profile != null) {
      await (db.update(db.hunterProfiles)..where((t) => t.id.equals(profile.id))).write(
        HunterProfilesCompanion(
          name: Value(name),
          moralFramework: Value(moralFramework),
          isOnboardingCompleted: const Value(true),
        ),
      );
    }

    // Icon mapping for addictions
    const iconMap = {
      'Pornography': 'visibility_off',
      'Masturbation / Lust': 'favorite_border',
      'Reels / Shorts': 'ondemand_video',
      'Gaming': 'sports_esports',
      'Smoking / Drinking': 'smoking_rooms',
      'Junk Food': 'fastfood',
    };

    // Create addiction trackers for each selected addiction
    final costPerAddiction = weeklySpending / (selectedAddictions.length * 7);
    for (final addiction in selectedAddictions) {
      await db.upsertAddiction(AddictionItemsCompanion(
        name: Value(addiction),
        iconName: Value(iconMap[addiction] ?? 'block'),
        avgMinutesWastedPerDay: Value(minutesWastedPerDay ~/ selectedAddictions.length),
        avgDailyFinancialCost: Value(costPerAddiction),
        isTracked: const Value(true),
        lastRelapseDate: Value(DateTime.now()),
      ));
    }

    // Seed initial daily quests
    await _generateDefaultQuests();
  }

  /// Perform daily check-in: increment streaks & award XP
  Future<void> dailyCheckIn() async {
    final profile = await db.getHunterProfile();
    if (profile == null) return;

    final xpGain = 50;
    var newXp = profile.currentXp + xpGain;
    var newLevel = profile.level;
    var newRank = profile.rank;

    // Level up check
    final required = RpgConstants.getXpRequiredForNextLevel(newLevel);
    if (newXp >= required) {
      newXp -= required;
      newLevel++;
      newRank = RpgConstants.getRankForLevel(newLevel);
    }

    // Stat boost on check-in
    await (db.update(db.hunterProfiles)..where((t) => t.id.equals(profile.id))).write(
      HunterProfilesCompanion(
        currentXp: Value(newXp),
        level: Value(newLevel),
        rank: Value(newRank),
        willpower: Value(profile.willpower + 1),
        discipline: Value(profile.discipline + 1),
      ),
    );
  }

  /// Log a relapse for a specific addiction — resets streak, deducts stats
  Future<void> logRelapse(int addictionId) async {
    await (db.update(db.addictionItems)..where((t) => t.id.equals(addictionId))).write(
      AddictionItemsCompanion(
        currentStreakSeconds: const Value(0),
        lastRelapseDate: Value(DateTime.now()),
      ),
    );

    // Stat penalty
    final profile = await db.getHunterProfile();
    if (profile != null) {
      await (db.update(db.hunterProfiles)..where((t) => t.id.equals(profile.id))).write(
        HunterProfilesCompanion(
          willpower: Value((profile.willpower - 2).clamp(1, 999)),
          vitality: Value((profile.vitality - 1).clamp(1, 999)),
        ),
      );
    }
  }

  /// Complete a quest — awards XP
  Future<void> completeQuest(int questId, int xpReward) async {
    await (db.update(db.aIQuests)..where((t) => t.id.equals(questId))).write(
      const AIQuestsCompanion(isCompleted: Value(true)),
    );

    final profile = await db.getHunterProfile();
    if (profile == null) return;

    var newXp = profile.currentXp + xpReward;
    var newLevel = profile.level;
    var newRank = profile.rank;

    final required = RpgConstants.getXpRequiredForNextLevel(newLevel);
    if (newXp >= required) {
      newXp -= required;
      newLevel++;
      newRank = RpgConstants.getRankForLevel(newLevel);
    }

    await (db.update(db.hunterProfiles)..where((t) => t.id.equals(profile.id))).write(
      HunterProfilesCompanion(
        currentXp: Value(newXp),
        level: Value(newLevel),
        rank: Value(newRank),
        focus: Value(profile.focus + 1),
      ),
    );
  }

  Future<void> _generateDefaultQuests() async {
    final today = DateTime.now();
    final quests = [
      {'title': '🏋️ Complete 30 push-ups', 'desc': 'Physical exercise resets dopamine pathways.', 'xp': 25},
      {'title': '📖 Read for 20 minutes', 'desc': 'Replace screen time with deep focused reading.', 'xp': 30},
      {'title': '🧘 5 minutes of deep breathing', 'desc': 'Box breathing activates your parasympathetic nervous system.', 'xp': 20},
      {'title': '✍️ Write 3 things you\'re grateful for', 'desc': 'Gratitude journaling rewires negative thought loops.', 'xp': 15},
      {'title': '🚶 Go for a 15 minute walk outside', 'desc': 'Sunlight and movement boost serotonin naturally.', 'xp': 25},
    ];

    for (final q in quests) {
      await db.into(db.aIQuests).insert(AIQuestsCompanion(
        title: Value(q['title'] as String),
        description: Value(q['desc'] as String),
        xpReward: Value(q['xp'] as int),
        assignedDate: Value(today),
      ));
    }
  }
}

/// Game service provider
final gameServiceProvider = Provider<GameService>((ref) {
  return GameService(ref.watch(databaseProvider));
});
