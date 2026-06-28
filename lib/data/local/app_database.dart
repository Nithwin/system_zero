import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class HunterProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withDefault(const Constant('Hunter'))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  IntColumn get currentXp => integer().withDefault(const Constant(0))();
  TextColumn get rank => text().withDefault(const Constant('E'))();
  IntColumn get willpower => integer().withDefault(const Constant(10))();
  IntColumn get focus => integer().withDefault(const Constant(10))();
  IntColumn get vitality => integer().withDefault(const Constant(10))();
  IntColumn get discipline => integer().withDefault(const Constant(10))();
  TextColumn get moralFramework => text().withDefault(const Constant('Stoic'))();
  BoolColumn get isOnboardingCompleted => boolean().withDefault(const Constant(false))();
}

class AddictionItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  TextColumn get iconName => text()();
  IntColumn get currentStreakSeconds => integer().withDefault(const Constant(0))();
  IntColumn get longestStreakSeconds => integer().withDefault(const Constant(0))();
  IntColumn get avgMinutesWastedPerDay => integer().withDefault(const Constant(60))();
  RealColumn get avgDailyFinancialCost => real().withDefault(const Constant(0.0))();
  DateTimeColumn get lastRelapseDate => dateTime().nullable()();
  BoolColumn get isTracked => boolean().withDefault(const Constant(true))();
}

class AIQuests extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  IntColumn get xpReward => integer().withDefault(const Constant(50))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get assignedDate => dateTime()();
}

@DriftDatabase(tables: [HunterProfiles, AddictionItems, AIQuests])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<HunterProfile?> getHunterProfile() async {
    final query = select(hunterProfiles);
    final results = await query.get();
    if (results.isEmpty) {
      final id = await into(hunterProfiles).insert(
        HunterProfilesCompanion.insert(name: const Value('Shadow Hunter')),
      );
      return (select(hunterProfiles)..where((tbl) => tbl.id.equals(id))).getSingle();
    }
    return results.first;
  }

  Future<void> updateHunterProfile(HunterProfilesCompanion profile) async {
    await update(hunterProfiles).write(profile);
  }

  /// Reactive stream of the hunter profile for Riverpod
  Stream<HunterProfile?> watchHunterProfile() {
    return select(hunterProfiles).watch().map((rows) => rows.isEmpty ? null : rows.first);
  }

  Stream<List<AddictionItem>> watchTrackedAddictions() {
    return (select(addictionItems)..where((tbl) => tbl.isTracked.equals(true))).watch();
  }

  Future<List<AddictionItem>> getAllAddictions() async {
    return select(addictionItems).get();
  }

  /// Watch today's quests
  Stream<List<AIQuest>> watchTodayQuests() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    return (select(aIQuests)
      ..where((t) => t.assignedDate.isBiggerOrEqualValue(startOfDay) & t.assignedDate.isSmallerThanValue(endOfDay))
    ).watch();
  }

  Future<void> upsertAddiction(AddictionItemsCompanion item) async {
    await into(addictionItems).insertOnConflictUpdate(item);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'system_zero.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
