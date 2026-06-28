// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $HunterProfilesTable extends HunterProfiles
    with TableInfo<$HunterProfilesTable, HunterProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HunterProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Hunter'),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _currentXpMeta = const VerificationMeta(
    'currentXp',
  );
  @override
  late final GeneratedColumn<int> currentXp = GeneratedColumn<int>(
    'current_xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rankMeta = const VerificationMeta('rank');
  @override
  late final GeneratedColumn<String> rank = GeneratedColumn<String>(
    'rank',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('E'),
  );
  static const VerificationMeta _willpowerMeta = const VerificationMeta(
    'willpower',
  );
  @override
  late final GeneratedColumn<int> willpower = GeneratedColumn<int>(
    'willpower',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _focusMeta = const VerificationMeta('focus');
  @override
  late final GeneratedColumn<int> focus = GeneratedColumn<int>(
    'focus',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _vitalityMeta = const VerificationMeta(
    'vitality',
  );
  @override
  late final GeneratedColumn<int> vitality = GeneratedColumn<int>(
    'vitality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _disciplineMeta = const VerificationMeta(
    'discipline',
  );
  @override
  late final GeneratedColumn<int> discipline = GeneratedColumn<int>(
    'discipline',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _moralFrameworkMeta = const VerificationMeta(
    'moralFramework',
  );
  @override
  late final GeneratedColumn<String> moralFramework = GeneratedColumn<String>(
    'moral_framework',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Stoic'),
  );
  static const VerificationMeta _isOnboardingCompletedMeta =
      const VerificationMeta('isOnboardingCompleted');
  @override
  late final GeneratedColumn<bool> isOnboardingCompleted =
      GeneratedColumn<bool>(
        'is_onboarding_completed',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_onboarding_completed" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    level,
    currentXp,
    rank,
    willpower,
    focus,
    vitality,
    discipline,
    moralFramework,
    isOnboardingCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hunter_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<HunterProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('current_xp')) {
      context.handle(
        _currentXpMeta,
        currentXp.isAcceptableOrUnknown(data['current_xp']!, _currentXpMeta),
      );
    }
    if (data.containsKey('rank')) {
      context.handle(
        _rankMeta,
        rank.isAcceptableOrUnknown(data['rank']!, _rankMeta),
      );
    }
    if (data.containsKey('willpower')) {
      context.handle(
        _willpowerMeta,
        willpower.isAcceptableOrUnknown(data['willpower']!, _willpowerMeta),
      );
    }
    if (data.containsKey('focus')) {
      context.handle(
        _focusMeta,
        focus.isAcceptableOrUnknown(data['focus']!, _focusMeta),
      );
    }
    if (data.containsKey('vitality')) {
      context.handle(
        _vitalityMeta,
        vitality.isAcceptableOrUnknown(data['vitality']!, _vitalityMeta),
      );
    }
    if (data.containsKey('discipline')) {
      context.handle(
        _disciplineMeta,
        discipline.isAcceptableOrUnknown(data['discipline']!, _disciplineMeta),
      );
    }
    if (data.containsKey('moral_framework')) {
      context.handle(
        _moralFrameworkMeta,
        moralFramework.isAcceptableOrUnknown(
          data['moral_framework']!,
          _moralFrameworkMeta,
        ),
      );
    }
    if (data.containsKey('is_onboarding_completed')) {
      context.handle(
        _isOnboardingCompletedMeta,
        isOnboardingCompleted.isAcceptableOrUnknown(
          data['is_onboarding_completed']!,
          _isOnboardingCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HunterProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HunterProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      currentXp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_xp'],
      )!,
      rank: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rank'],
      )!,
      willpower: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}willpower'],
      )!,
      focus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus'],
      )!,
      vitality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vitality'],
      )!,
      discipline: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discipline'],
      )!,
      moralFramework: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moral_framework'],
      )!,
      isOnboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_onboarding_completed'],
      )!,
    );
  }

  @override
  $HunterProfilesTable createAlias(String alias) {
    return $HunterProfilesTable(attachedDatabase, alias);
  }
}

class HunterProfile extends DataClass implements Insertable<HunterProfile> {
  final int id;
  final String name;
  final int level;
  final int currentXp;
  final String rank;
  final int willpower;
  final int focus;
  final int vitality;
  final int discipline;
  final String moralFramework;
  final bool isOnboardingCompleted;
  const HunterProfile({
    required this.id,
    required this.name,
    required this.level,
    required this.currentXp,
    required this.rank,
    required this.willpower,
    required this.focus,
    required this.vitality,
    required this.discipline,
    required this.moralFramework,
    required this.isOnboardingCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['level'] = Variable<int>(level);
    map['current_xp'] = Variable<int>(currentXp);
    map['rank'] = Variable<String>(rank);
    map['willpower'] = Variable<int>(willpower);
    map['focus'] = Variable<int>(focus);
    map['vitality'] = Variable<int>(vitality);
    map['discipline'] = Variable<int>(discipline);
    map['moral_framework'] = Variable<String>(moralFramework);
    map['is_onboarding_completed'] = Variable<bool>(isOnboardingCompleted);
    return map;
  }

  HunterProfilesCompanion toCompanion(bool nullToAbsent) {
    return HunterProfilesCompanion(
      id: Value(id),
      name: Value(name),
      level: Value(level),
      currentXp: Value(currentXp),
      rank: Value(rank),
      willpower: Value(willpower),
      focus: Value(focus),
      vitality: Value(vitality),
      discipline: Value(discipline),
      moralFramework: Value(moralFramework),
      isOnboardingCompleted: Value(isOnboardingCompleted),
    );
  }

  factory HunterProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HunterProfile(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      level: serializer.fromJson<int>(json['level']),
      currentXp: serializer.fromJson<int>(json['currentXp']),
      rank: serializer.fromJson<String>(json['rank']),
      willpower: serializer.fromJson<int>(json['willpower']),
      focus: serializer.fromJson<int>(json['focus']),
      vitality: serializer.fromJson<int>(json['vitality']),
      discipline: serializer.fromJson<int>(json['discipline']),
      moralFramework: serializer.fromJson<String>(json['moralFramework']),
      isOnboardingCompleted: serializer.fromJson<bool>(
        json['isOnboardingCompleted'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'level': serializer.toJson<int>(level),
      'currentXp': serializer.toJson<int>(currentXp),
      'rank': serializer.toJson<String>(rank),
      'willpower': serializer.toJson<int>(willpower),
      'focus': serializer.toJson<int>(focus),
      'vitality': serializer.toJson<int>(vitality),
      'discipline': serializer.toJson<int>(discipline),
      'moralFramework': serializer.toJson<String>(moralFramework),
      'isOnboardingCompleted': serializer.toJson<bool>(isOnboardingCompleted),
    };
  }

  HunterProfile copyWith({
    int? id,
    String? name,
    int? level,
    int? currentXp,
    String? rank,
    int? willpower,
    int? focus,
    int? vitality,
    int? discipline,
    String? moralFramework,
    bool? isOnboardingCompleted,
  }) => HunterProfile(
    id: id ?? this.id,
    name: name ?? this.name,
    level: level ?? this.level,
    currentXp: currentXp ?? this.currentXp,
    rank: rank ?? this.rank,
    willpower: willpower ?? this.willpower,
    focus: focus ?? this.focus,
    vitality: vitality ?? this.vitality,
    discipline: discipline ?? this.discipline,
    moralFramework: moralFramework ?? this.moralFramework,
    isOnboardingCompleted: isOnboardingCompleted ?? this.isOnboardingCompleted,
  );
  HunterProfile copyWithCompanion(HunterProfilesCompanion data) {
    return HunterProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      level: data.level.present ? data.level.value : this.level,
      currentXp: data.currentXp.present ? data.currentXp.value : this.currentXp,
      rank: data.rank.present ? data.rank.value : this.rank,
      willpower: data.willpower.present ? data.willpower.value : this.willpower,
      focus: data.focus.present ? data.focus.value : this.focus,
      vitality: data.vitality.present ? data.vitality.value : this.vitality,
      discipline: data.discipline.present
          ? data.discipline.value
          : this.discipline,
      moralFramework: data.moralFramework.present
          ? data.moralFramework.value
          : this.moralFramework,
      isOnboardingCompleted: data.isOnboardingCompleted.present
          ? data.isOnboardingCompleted.value
          : this.isOnboardingCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HunterProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('level: $level, ')
          ..write('currentXp: $currentXp, ')
          ..write('rank: $rank, ')
          ..write('willpower: $willpower, ')
          ..write('focus: $focus, ')
          ..write('vitality: $vitality, ')
          ..write('discipline: $discipline, ')
          ..write('moralFramework: $moralFramework, ')
          ..write('isOnboardingCompleted: $isOnboardingCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    level,
    currentXp,
    rank,
    willpower,
    focus,
    vitality,
    discipline,
    moralFramework,
    isOnboardingCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HunterProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.level == this.level &&
          other.currentXp == this.currentXp &&
          other.rank == this.rank &&
          other.willpower == this.willpower &&
          other.focus == this.focus &&
          other.vitality == this.vitality &&
          other.discipline == this.discipline &&
          other.moralFramework == this.moralFramework &&
          other.isOnboardingCompleted == this.isOnboardingCompleted);
}

class HunterProfilesCompanion extends UpdateCompanion<HunterProfile> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> level;
  final Value<int> currentXp;
  final Value<String> rank;
  final Value<int> willpower;
  final Value<int> focus;
  final Value<int> vitality;
  final Value<int> discipline;
  final Value<String> moralFramework;
  final Value<bool> isOnboardingCompleted;
  const HunterProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.level = const Value.absent(),
    this.currentXp = const Value.absent(),
    this.rank = const Value.absent(),
    this.willpower = const Value.absent(),
    this.focus = const Value.absent(),
    this.vitality = const Value.absent(),
    this.discipline = const Value.absent(),
    this.moralFramework = const Value.absent(),
    this.isOnboardingCompleted = const Value.absent(),
  });
  HunterProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.level = const Value.absent(),
    this.currentXp = const Value.absent(),
    this.rank = const Value.absent(),
    this.willpower = const Value.absent(),
    this.focus = const Value.absent(),
    this.vitality = const Value.absent(),
    this.discipline = const Value.absent(),
    this.moralFramework = const Value.absent(),
    this.isOnboardingCompleted = const Value.absent(),
  });
  static Insertable<HunterProfile> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? level,
    Expression<int>? currentXp,
    Expression<String>? rank,
    Expression<int>? willpower,
    Expression<int>? focus,
    Expression<int>? vitality,
    Expression<int>? discipline,
    Expression<String>? moralFramework,
    Expression<bool>? isOnboardingCompleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (level != null) 'level': level,
      if (currentXp != null) 'current_xp': currentXp,
      if (rank != null) 'rank': rank,
      if (willpower != null) 'willpower': willpower,
      if (focus != null) 'focus': focus,
      if (vitality != null) 'vitality': vitality,
      if (discipline != null) 'discipline': discipline,
      if (moralFramework != null) 'moral_framework': moralFramework,
      if (isOnboardingCompleted != null)
        'is_onboarding_completed': isOnboardingCompleted,
    });
  }

  HunterProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? level,
    Value<int>? currentXp,
    Value<String>? rank,
    Value<int>? willpower,
    Value<int>? focus,
    Value<int>? vitality,
    Value<int>? discipline,
    Value<String>? moralFramework,
    Value<bool>? isOnboardingCompleted,
  }) {
    return HunterProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      currentXp: currentXp ?? this.currentXp,
      rank: rank ?? this.rank,
      willpower: willpower ?? this.willpower,
      focus: focus ?? this.focus,
      vitality: vitality ?? this.vitality,
      discipline: discipline ?? this.discipline,
      moralFramework: moralFramework ?? this.moralFramework,
      isOnboardingCompleted:
          isOnboardingCompleted ?? this.isOnboardingCompleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (currentXp.present) {
      map['current_xp'] = Variable<int>(currentXp.value);
    }
    if (rank.present) {
      map['rank'] = Variable<String>(rank.value);
    }
    if (willpower.present) {
      map['willpower'] = Variable<int>(willpower.value);
    }
    if (focus.present) {
      map['focus'] = Variable<int>(focus.value);
    }
    if (vitality.present) {
      map['vitality'] = Variable<int>(vitality.value);
    }
    if (discipline.present) {
      map['discipline'] = Variable<int>(discipline.value);
    }
    if (moralFramework.present) {
      map['moral_framework'] = Variable<String>(moralFramework.value);
    }
    if (isOnboardingCompleted.present) {
      map['is_onboarding_completed'] = Variable<bool>(
        isOnboardingCompleted.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HunterProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('level: $level, ')
          ..write('currentXp: $currentXp, ')
          ..write('rank: $rank, ')
          ..write('willpower: $willpower, ')
          ..write('focus: $focus, ')
          ..write('vitality: $vitality, ')
          ..write('discipline: $discipline, ')
          ..write('moralFramework: $moralFramework, ')
          ..write('isOnboardingCompleted: $isOnboardingCompleted')
          ..write(')'))
        .toString();
  }
}

class $AddictionItemsTable extends AddictionItems
    with TableInfo<$AddictionItemsTable, AddictionItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AddictionItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentStreakSecondsMeta =
      const VerificationMeta('currentStreakSeconds');
  @override
  late final GeneratedColumn<int> currentStreakSeconds = GeneratedColumn<int>(
    'current_streak_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _longestStreakSecondsMeta =
      const VerificationMeta('longestStreakSeconds');
  @override
  late final GeneratedColumn<int> longestStreakSeconds = GeneratedColumn<int>(
    'longest_streak_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _avgMinutesWastedPerDayMeta =
      const VerificationMeta('avgMinutesWastedPerDay');
  @override
  late final GeneratedColumn<int> avgMinutesWastedPerDay = GeneratedColumn<int>(
    'avg_minutes_wasted_per_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _avgDailyFinancialCostMeta =
      const VerificationMeta('avgDailyFinancialCost');
  @override
  late final GeneratedColumn<double> avgDailyFinancialCost =
      GeneratedColumn<double>(
        'avg_daily_financial_cost',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _lastRelapseDateMeta = const VerificationMeta(
    'lastRelapseDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastRelapseDate =
      GeneratedColumn<DateTime>(
        'last_relapse_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isTrackedMeta = const VerificationMeta(
    'isTracked',
  );
  @override
  late final GeneratedColumn<bool> isTracked = GeneratedColumn<bool>(
    'is_tracked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_tracked" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    iconName,
    currentStreakSeconds,
    longestStreakSeconds,
    avgMinutesWastedPerDay,
    avgDailyFinancialCost,
    lastRelapseDate,
    isTracked,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'addiction_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<AddictionItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    } else if (isInserting) {
      context.missing(_iconNameMeta);
    }
    if (data.containsKey('current_streak_seconds')) {
      context.handle(
        _currentStreakSecondsMeta,
        currentStreakSeconds.isAcceptableOrUnknown(
          data['current_streak_seconds']!,
          _currentStreakSecondsMeta,
        ),
      );
    }
    if (data.containsKey('longest_streak_seconds')) {
      context.handle(
        _longestStreakSecondsMeta,
        longestStreakSeconds.isAcceptableOrUnknown(
          data['longest_streak_seconds']!,
          _longestStreakSecondsMeta,
        ),
      );
    }
    if (data.containsKey('avg_minutes_wasted_per_day')) {
      context.handle(
        _avgMinutesWastedPerDayMeta,
        avgMinutesWastedPerDay.isAcceptableOrUnknown(
          data['avg_minutes_wasted_per_day']!,
          _avgMinutesWastedPerDayMeta,
        ),
      );
    }
    if (data.containsKey('avg_daily_financial_cost')) {
      context.handle(
        _avgDailyFinancialCostMeta,
        avgDailyFinancialCost.isAcceptableOrUnknown(
          data['avg_daily_financial_cost']!,
          _avgDailyFinancialCostMeta,
        ),
      );
    }
    if (data.containsKey('last_relapse_date')) {
      context.handle(
        _lastRelapseDateMeta,
        lastRelapseDate.isAcceptableOrUnknown(
          data['last_relapse_date']!,
          _lastRelapseDateMeta,
        ),
      );
    }
    if (data.containsKey('is_tracked')) {
      context.handle(
        _isTrackedMeta,
        isTracked.isAcceptableOrUnknown(data['is_tracked']!, _isTrackedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AddictionItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AddictionItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      currentStreakSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_streak_seconds'],
      )!,
      longestStreakSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}longest_streak_seconds'],
      )!,
      avgMinutesWastedPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_minutes_wasted_per_day'],
      )!,
      avgDailyFinancialCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_daily_financial_cost'],
      )!,
      lastRelapseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_relapse_date'],
      ),
      isTracked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_tracked'],
      )!,
    );
  }

  @override
  $AddictionItemsTable createAlias(String alias) {
    return $AddictionItemsTable(attachedDatabase, alias);
  }
}

class AddictionItem extends DataClass implements Insertable<AddictionItem> {
  final int id;
  final String name;
  final String iconName;
  final int currentStreakSeconds;
  final int longestStreakSeconds;
  final int avgMinutesWastedPerDay;
  final double avgDailyFinancialCost;
  final DateTime? lastRelapseDate;
  final bool isTracked;
  const AddictionItem({
    required this.id,
    required this.name,
    required this.iconName,
    required this.currentStreakSeconds,
    required this.longestStreakSeconds,
    required this.avgMinutesWastedPerDay,
    required this.avgDailyFinancialCost,
    this.lastRelapseDate,
    required this.isTracked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon_name'] = Variable<String>(iconName);
    map['current_streak_seconds'] = Variable<int>(currentStreakSeconds);
    map['longest_streak_seconds'] = Variable<int>(longestStreakSeconds);
    map['avg_minutes_wasted_per_day'] = Variable<int>(avgMinutesWastedPerDay);
    map['avg_daily_financial_cost'] = Variable<double>(avgDailyFinancialCost);
    if (!nullToAbsent || lastRelapseDate != null) {
      map['last_relapse_date'] = Variable<DateTime>(lastRelapseDate);
    }
    map['is_tracked'] = Variable<bool>(isTracked);
    return map;
  }

  AddictionItemsCompanion toCompanion(bool nullToAbsent) {
    return AddictionItemsCompanion(
      id: Value(id),
      name: Value(name),
      iconName: Value(iconName),
      currentStreakSeconds: Value(currentStreakSeconds),
      longestStreakSeconds: Value(longestStreakSeconds),
      avgMinutesWastedPerDay: Value(avgMinutesWastedPerDay),
      avgDailyFinancialCost: Value(avgDailyFinancialCost),
      lastRelapseDate: lastRelapseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRelapseDate),
      isTracked: Value(isTracked),
    );
  }

  factory AddictionItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AddictionItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      iconName: serializer.fromJson<String>(json['iconName']),
      currentStreakSeconds: serializer.fromJson<int>(
        json['currentStreakSeconds'],
      ),
      longestStreakSeconds: serializer.fromJson<int>(
        json['longestStreakSeconds'],
      ),
      avgMinutesWastedPerDay: serializer.fromJson<int>(
        json['avgMinutesWastedPerDay'],
      ),
      avgDailyFinancialCost: serializer.fromJson<double>(
        json['avgDailyFinancialCost'],
      ),
      lastRelapseDate: serializer.fromJson<DateTime?>(json['lastRelapseDate']),
      isTracked: serializer.fromJson<bool>(json['isTracked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'iconName': serializer.toJson<String>(iconName),
      'currentStreakSeconds': serializer.toJson<int>(currentStreakSeconds),
      'longestStreakSeconds': serializer.toJson<int>(longestStreakSeconds),
      'avgMinutesWastedPerDay': serializer.toJson<int>(avgMinutesWastedPerDay),
      'avgDailyFinancialCost': serializer.toJson<double>(avgDailyFinancialCost),
      'lastRelapseDate': serializer.toJson<DateTime?>(lastRelapseDate),
      'isTracked': serializer.toJson<bool>(isTracked),
    };
  }

  AddictionItem copyWith({
    int? id,
    String? name,
    String? iconName,
    int? currentStreakSeconds,
    int? longestStreakSeconds,
    int? avgMinutesWastedPerDay,
    double? avgDailyFinancialCost,
    Value<DateTime?> lastRelapseDate = const Value.absent(),
    bool? isTracked,
  }) => AddictionItem(
    id: id ?? this.id,
    name: name ?? this.name,
    iconName: iconName ?? this.iconName,
    currentStreakSeconds: currentStreakSeconds ?? this.currentStreakSeconds,
    longestStreakSeconds: longestStreakSeconds ?? this.longestStreakSeconds,
    avgMinutesWastedPerDay:
        avgMinutesWastedPerDay ?? this.avgMinutesWastedPerDay,
    avgDailyFinancialCost: avgDailyFinancialCost ?? this.avgDailyFinancialCost,
    lastRelapseDate: lastRelapseDate.present
        ? lastRelapseDate.value
        : this.lastRelapseDate,
    isTracked: isTracked ?? this.isTracked,
  );
  AddictionItem copyWithCompanion(AddictionItemsCompanion data) {
    return AddictionItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      currentStreakSeconds: data.currentStreakSeconds.present
          ? data.currentStreakSeconds.value
          : this.currentStreakSeconds,
      longestStreakSeconds: data.longestStreakSeconds.present
          ? data.longestStreakSeconds.value
          : this.longestStreakSeconds,
      avgMinutesWastedPerDay: data.avgMinutesWastedPerDay.present
          ? data.avgMinutesWastedPerDay.value
          : this.avgMinutesWastedPerDay,
      avgDailyFinancialCost: data.avgDailyFinancialCost.present
          ? data.avgDailyFinancialCost.value
          : this.avgDailyFinancialCost,
      lastRelapseDate: data.lastRelapseDate.present
          ? data.lastRelapseDate.value
          : this.lastRelapseDate,
      isTracked: data.isTracked.present ? data.isTracked.value : this.isTracked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AddictionItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconName: $iconName, ')
          ..write('currentStreakSeconds: $currentStreakSeconds, ')
          ..write('longestStreakSeconds: $longestStreakSeconds, ')
          ..write('avgMinutesWastedPerDay: $avgMinutesWastedPerDay, ')
          ..write('avgDailyFinancialCost: $avgDailyFinancialCost, ')
          ..write('lastRelapseDate: $lastRelapseDate, ')
          ..write('isTracked: $isTracked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    iconName,
    currentStreakSeconds,
    longestStreakSeconds,
    avgMinutesWastedPerDay,
    avgDailyFinancialCost,
    lastRelapseDate,
    isTracked,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AddictionItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.iconName == this.iconName &&
          other.currentStreakSeconds == this.currentStreakSeconds &&
          other.longestStreakSeconds == this.longestStreakSeconds &&
          other.avgMinutesWastedPerDay == this.avgMinutesWastedPerDay &&
          other.avgDailyFinancialCost == this.avgDailyFinancialCost &&
          other.lastRelapseDate == this.lastRelapseDate &&
          other.isTracked == this.isTracked);
}

class AddictionItemsCompanion extends UpdateCompanion<AddictionItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> iconName;
  final Value<int> currentStreakSeconds;
  final Value<int> longestStreakSeconds;
  final Value<int> avgMinutesWastedPerDay;
  final Value<double> avgDailyFinancialCost;
  final Value<DateTime?> lastRelapseDate;
  final Value<bool> isTracked;
  const AddictionItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.iconName = const Value.absent(),
    this.currentStreakSeconds = const Value.absent(),
    this.longestStreakSeconds = const Value.absent(),
    this.avgMinutesWastedPerDay = const Value.absent(),
    this.avgDailyFinancialCost = const Value.absent(),
    this.lastRelapseDate = const Value.absent(),
    this.isTracked = const Value.absent(),
  });
  AddictionItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String iconName,
    this.currentStreakSeconds = const Value.absent(),
    this.longestStreakSeconds = const Value.absent(),
    this.avgMinutesWastedPerDay = const Value.absent(),
    this.avgDailyFinancialCost = const Value.absent(),
    this.lastRelapseDate = const Value.absent(),
    this.isTracked = const Value.absent(),
  }) : name = Value(name),
       iconName = Value(iconName);
  static Insertable<AddictionItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? iconName,
    Expression<int>? currentStreakSeconds,
    Expression<int>? longestStreakSeconds,
    Expression<int>? avgMinutesWastedPerDay,
    Expression<double>? avgDailyFinancialCost,
    Expression<DateTime>? lastRelapseDate,
    Expression<bool>? isTracked,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (iconName != null) 'icon_name': iconName,
      if (currentStreakSeconds != null)
        'current_streak_seconds': currentStreakSeconds,
      if (longestStreakSeconds != null)
        'longest_streak_seconds': longestStreakSeconds,
      if (avgMinutesWastedPerDay != null)
        'avg_minutes_wasted_per_day': avgMinutesWastedPerDay,
      if (avgDailyFinancialCost != null)
        'avg_daily_financial_cost': avgDailyFinancialCost,
      if (lastRelapseDate != null) 'last_relapse_date': lastRelapseDate,
      if (isTracked != null) 'is_tracked': isTracked,
    });
  }

  AddictionItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? iconName,
    Value<int>? currentStreakSeconds,
    Value<int>? longestStreakSeconds,
    Value<int>? avgMinutesWastedPerDay,
    Value<double>? avgDailyFinancialCost,
    Value<DateTime?>? lastRelapseDate,
    Value<bool>? isTracked,
  }) {
    return AddictionItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      iconName: iconName ?? this.iconName,
      currentStreakSeconds: currentStreakSeconds ?? this.currentStreakSeconds,
      longestStreakSeconds: longestStreakSeconds ?? this.longestStreakSeconds,
      avgMinutesWastedPerDay:
          avgMinutesWastedPerDay ?? this.avgMinutesWastedPerDay,
      avgDailyFinancialCost:
          avgDailyFinancialCost ?? this.avgDailyFinancialCost,
      lastRelapseDate: lastRelapseDate ?? this.lastRelapseDate,
      isTracked: isTracked ?? this.isTracked,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (currentStreakSeconds.present) {
      map['current_streak_seconds'] = Variable<int>(currentStreakSeconds.value);
    }
    if (longestStreakSeconds.present) {
      map['longest_streak_seconds'] = Variable<int>(longestStreakSeconds.value);
    }
    if (avgMinutesWastedPerDay.present) {
      map['avg_minutes_wasted_per_day'] = Variable<int>(
        avgMinutesWastedPerDay.value,
      );
    }
    if (avgDailyFinancialCost.present) {
      map['avg_daily_financial_cost'] = Variable<double>(
        avgDailyFinancialCost.value,
      );
    }
    if (lastRelapseDate.present) {
      map['last_relapse_date'] = Variable<DateTime>(lastRelapseDate.value);
    }
    if (isTracked.present) {
      map['is_tracked'] = Variable<bool>(isTracked.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AddictionItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconName: $iconName, ')
          ..write('currentStreakSeconds: $currentStreakSeconds, ')
          ..write('longestStreakSeconds: $longestStreakSeconds, ')
          ..write('avgMinutesWastedPerDay: $avgMinutesWastedPerDay, ')
          ..write('avgDailyFinancialCost: $avgDailyFinancialCost, ')
          ..write('lastRelapseDate: $lastRelapseDate, ')
          ..write('isTracked: $isTracked')
          ..write(')'))
        .toString();
  }
}

class $AIQuestsTable extends AIQuests with TableInfo<$AIQuestsTable, AIQuest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AIQuestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _xpRewardMeta = const VerificationMeta(
    'xpReward',
  );
  @override
  late final GeneratedColumn<int> xpReward = GeneratedColumn<int>(
    'xp_reward',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(50),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _assignedDateMeta = const VerificationMeta(
    'assignedDate',
  );
  @override
  late final GeneratedColumn<DateTime> assignedDate = GeneratedColumn<DateTime>(
    'assigned_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    xpReward,
    isCompleted,
    assignedDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'a_i_quests';
  @override
  VerificationContext validateIntegrity(
    Insertable<AIQuest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('xp_reward')) {
      context.handle(
        _xpRewardMeta,
        xpReward.isAcceptableOrUnknown(data['xp_reward']!, _xpRewardMeta),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('assigned_date')) {
      context.handle(
        _assignedDateMeta,
        assignedDate.isAcceptableOrUnknown(
          data['assigned_date']!,
          _assignedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assignedDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AIQuest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AIQuest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      xpReward: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp_reward'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      assignedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}assigned_date'],
      )!,
    );
  }

  @override
  $AIQuestsTable createAlias(String alias) {
    return $AIQuestsTable(attachedDatabase, alias);
  }
}

class AIQuest extends DataClass implements Insertable<AIQuest> {
  final int id;
  final String title;
  final String description;
  final int xpReward;
  final bool isCompleted;
  final DateTime assignedDate;
  const AIQuest({
    required this.id,
    required this.title,
    required this.description,
    required this.xpReward,
    required this.isCompleted,
    required this.assignedDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['xp_reward'] = Variable<int>(xpReward);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['assigned_date'] = Variable<DateTime>(assignedDate);
    return map;
  }

  AIQuestsCompanion toCompanion(bool nullToAbsent) {
    return AIQuestsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      xpReward: Value(xpReward),
      isCompleted: Value(isCompleted),
      assignedDate: Value(assignedDate),
    );
  }

  factory AIQuest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AIQuest(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      xpReward: serializer.fromJson<int>(json['xpReward']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      assignedDate: serializer.fromJson<DateTime>(json['assignedDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'xpReward': serializer.toJson<int>(xpReward),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'assignedDate': serializer.toJson<DateTime>(assignedDate),
    };
  }

  AIQuest copyWith({
    int? id,
    String? title,
    String? description,
    int? xpReward,
    bool? isCompleted,
    DateTime? assignedDate,
  }) => AIQuest(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    xpReward: xpReward ?? this.xpReward,
    isCompleted: isCompleted ?? this.isCompleted,
    assignedDate: assignedDate ?? this.assignedDate,
  );
  AIQuest copyWithCompanion(AIQuestsCompanion data) {
    return AIQuest(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      xpReward: data.xpReward.present ? data.xpReward.value : this.xpReward,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      assignedDate: data.assignedDate.present
          ? data.assignedDate.value
          : this.assignedDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AIQuest(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('xpReward: $xpReward, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('assignedDate: $assignedDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, xpReward, isCompleted, assignedDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AIQuest &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.xpReward == this.xpReward &&
          other.isCompleted == this.isCompleted &&
          other.assignedDate == this.assignedDate);
}

class AIQuestsCompanion extends UpdateCompanion<AIQuest> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<int> xpReward;
  final Value<bool> isCompleted;
  final Value<DateTime> assignedDate;
  const AIQuestsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.xpReward = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.assignedDate = const Value.absent(),
  });
  AIQuestsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    this.xpReward = const Value.absent(),
    this.isCompleted = const Value.absent(),
    required DateTime assignedDate,
  }) : title = Value(title),
       description = Value(description),
       assignedDate = Value(assignedDate);
  static Insertable<AIQuest> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? xpReward,
    Expression<bool>? isCompleted,
    Expression<DateTime>? assignedDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (xpReward != null) 'xp_reward': xpReward,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (assignedDate != null) 'assigned_date': assignedDate,
    });
  }

  AIQuestsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<int>? xpReward,
    Value<bool>? isCompleted,
    Value<DateTime>? assignedDate,
  }) {
    return AIQuestsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      xpReward: xpReward ?? this.xpReward,
      isCompleted: isCompleted ?? this.isCompleted,
      assignedDate: assignedDate ?? this.assignedDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (xpReward.present) {
      map['xp_reward'] = Variable<int>(xpReward.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (assignedDate.present) {
      map['assigned_date'] = Variable<DateTime>(assignedDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AIQuestsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('xpReward: $xpReward, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('assignedDate: $assignedDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HunterProfilesTable hunterProfiles = $HunterProfilesTable(this);
  late final $AddictionItemsTable addictionItems = $AddictionItemsTable(this);
  late final $AIQuestsTable aIQuests = $AIQuestsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    hunterProfiles,
    addictionItems,
    aIQuests,
  ];
}

typedef $$HunterProfilesTableCreateCompanionBuilder =
    HunterProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> level,
      Value<int> currentXp,
      Value<String> rank,
      Value<int> willpower,
      Value<int> focus,
      Value<int> vitality,
      Value<int> discipline,
      Value<String> moralFramework,
      Value<bool> isOnboardingCompleted,
    });
typedef $$HunterProfilesTableUpdateCompanionBuilder =
    HunterProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> level,
      Value<int> currentXp,
      Value<String> rank,
      Value<int> willpower,
      Value<int> focus,
      Value<int> vitality,
      Value<int> discipline,
      Value<String> moralFramework,
      Value<bool> isOnboardingCompleted,
    });

class $$HunterProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $HunterProfilesTable> {
  $$HunterProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentXp => $composableBuilder(
    column: $table.currentXp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get willpower => $composableBuilder(
    column: $table.willpower,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vitality => $composableBuilder(
    column: $table.vitality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discipline => $composableBuilder(
    column: $table.discipline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moralFramework => $composableBuilder(
    column: $table.moralFramework,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOnboardingCompleted => $composableBuilder(
    column: $table.isOnboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HunterProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $HunterProfilesTable> {
  $$HunterProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentXp => $composableBuilder(
    column: $table.currentXp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get willpower => $composableBuilder(
    column: $table.willpower,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vitality => $composableBuilder(
    column: $table.vitality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discipline => $composableBuilder(
    column: $table.discipline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moralFramework => $composableBuilder(
    column: $table.moralFramework,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOnboardingCompleted => $composableBuilder(
    column: $table.isOnboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HunterProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HunterProfilesTable> {
  $$HunterProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get currentXp =>
      $composableBuilder(column: $table.currentXp, builder: (column) => column);

  GeneratedColumn<String> get rank =>
      $composableBuilder(column: $table.rank, builder: (column) => column);

  GeneratedColumn<int> get willpower =>
      $composableBuilder(column: $table.willpower, builder: (column) => column);

  GeneratedColumn<int> get focus =>
      $composableBuilder(column: $table.focus, builder: (column) => column);

  GeneratedColumn<int> get vitality =>
      $composableBuilder(column: $table.vitality, builder: (column) => column);

  GeneratedColumn<int> get discipline => $composableBuilder(
    column: $table.discipline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moralFramework => $composableBuilder(
    column: $table.moralFramework,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOnboardingCompleted => $composableBuilder(
    column: $table.isOnboardingCompleted,
    builder: (column) => column,
  );
}

class $$HunterProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HunterProfilesTable,
          HunterProfile,
          $$HunterProfilesTableFilterComposer,
          $$HunterProfilesTableOrderingComposer,
          $$HunterProfilesTableAnnotationComposer,
          $$HunterProfilesTableCreateCompanionBuilder,
          $$HunterProfilesTableUpdateCompanionBuilder,
          (
            HunterProfile,
            BaseReferences<_$AppDatabase, $HunterProfilesTable, HunterProfile>,
          ),
          HunterProfile,
          PrefetchHooks Function()
        > {
  $$HunterProfilesTableTableManager(
    _$AppDatabase db,
    $HunterProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HunterProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HunterProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HunterProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> currentXp = const Value.absent(),
                Value<String> rank = const Value.absent(),
                Value<int> willpower = const Value.absent(),
                Value<int> focus = const Value.absent(),
                Value<int> vitality = const Value.absent(),
                Value<int> discipline = const Value.absent(),
                Value<String> moralFramework = const Value.absent(),
                Value<bool> isOnboardingCompleted = const Value.absent(),
              }) => HunterProfilesCompanion(
                id: id,
                name: name,
                level: level,
                currentXp: currentXp,
                rank: rank,
                willpower: willpower,
                focus: focus,
                vitality: vitality,
                discipline: discipline,
                moralFramework: moralFramework,
                isOnboardingCompleted: isOnboardingCompleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> currentXp = const Value.absent(),
                Value<String> rank = const Value.absent(),
                Value<int> willpower = const Value.absent(),
                Value<int> focus = const Value.absent(),
                Value<int> vitality = const Value.absent(),
                Value<int> discipline = const Value.absent(),
                Value<String> moralFramework = const Value.absent(),
                Value<bool> isOnboardingCompleted = const Value.absent(),
              }) => HunterProfilesCompanion.insert(
                id: id,
                name: name,
                level: level,
                currentXp: currentXp,
                rank: rank,
                willpower: willpower,
                focus: focus,
                vitality: vitality,
                discipline: discipline,
                moralFramework: moralFramework,
                isOnboardingCompleted: isOnboardingCompleted,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HunterProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HunterProfilesTable,
      HunterProfile,
      $$HunterProfilesTableFilterComposer,
      $$HunterProfilesTableOrderingComposer,
      $$HunterProfilesTableAnnotationComposer,
      $$HunterProfilesTableCreateCompanionBuilder,
      $$HunterProfilesTableUpdateCompanionBuilder,
      (
        HunterProfile,
        BaseReferences<_$AppDatabase, $HunterProfilesTable, HunterProfile>,
      ),
      HunterProfile,
      PrefetchHooks Function()
    >;
typedef $$AddictionItemsTableCreateCompanionBuilder =
    AddictionItemsCompanion Function({
      Value<int> id,
      required String name,
      required String iconName,
      Value<int> currentStreakSeconds,
      Value<int> longestStreakSeconds,
      Value<int> avgMinutesWastedPerDay,
      Value<double> avgDailyFinancialCost,
      Value<DateTime?> lastRelapseDate,
      Value<bool> isTracked,
    });
typedef $$AddictionItemsTableUpdateCompanionBuilder =
    AddictionItemsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> iconName,
      Value<int> currentStreakSeconds,
      Value<int> longestStreakSeconds,
      Value<int> avgMinutesWastedPerDay,
      Value<double> avgDailyFinancialCost,
      Value<DateTime?> lastRelapseDate,
      Value<bool> isTracked,
    });

class $$AddictionItemsTableFilterComposer
    extends Composer<_$AppDatabase, $AddictionItemsTable> {
  $$AddictionItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStreakSeconds => $composableBuilder(
    column: $table.currentStreakSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longestStreakSeconds => $composableBuilder(
    column: $table.longestStreakSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgMinutesWastedPerDay => $composableBuilder(
    column: $table.avgMinutesWastedPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgDailyFinancialCost => $composableBuilder(
    column: $table.avgDailyFinancialCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastRelapseDate => $composableBuilder(
    column: $table.lastRelapseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTracked => $composableBuilder(
    column: $table.isTracked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AddictionItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $AddictionItemsTable> {
  $$AddictionItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStreakSeconds => $composableBuilder(
    column: $table.currentStreakSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longestStreakSeconds => $composableBuilder(
    column: $table.longestStreakSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgMinutesWastedPerDay => $composableBuilder(
    column: $table.avgMinutesWastedPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgDailyFinancialCost => $composableBuilder(
    column: $table.avgDailyFinancialCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastRelapseDate => $composableBuilder(
    column: $table.lastRelapseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTracked => $composableBuilder(
    column: $table.isTracked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AddictionItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AddictionItemsTable> {
  $$AddictionItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<int> get currentStreakSeconds => $composableBuilder(
    column: $table.currentStreakSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get longestStreakSeconds => $composableBuilder(
    column: $table.longestStreakSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avgMinutesWastedPerDay => $composableBuilder(
    column: $table.avgMinutesWastedPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgDailyFinancialCost => $composableBuilder(
    column: $table.avgDailyFinancialCost,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastRelapseDate => $composableBuilder(
    column: $table.lastRelapseDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isTracked =>
      $composableBuilder(column: $table.isTracked, builder: (column) => column);
}

class $$AddictionItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AddictionItemsTable,
          AddictionItem,
          $$AddictionItemsTableFilterComposer,
          $$AddictionItemsTableOrderingComposer,
          $$AddictionItemsTableAnnotationComposer,
          $$AddictionItemsTableCreateCompanionBuilder,
          $$AddictionItemsTableUpdateCompanionBuilder,
          (
            AddictionItem,
            BaseReferences<_$AppDatabase, $AddictionItemsTable, AddictionItem>,
          ),
          AddictionItem,
          PrefetchHooks Function()
        > {
  $$AddictionItemsTableTableManager(
    _$AppDatabase db,
    $AddictionItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AddictionItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AddictionItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AddictionItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<int> currentStreakSeconds = const Value.absent(),
                Value<int> longestStreakSeconds = const Value.absent(),
                Value<int> avgMinutesWastedPerDay = const Value.absent(),
                Value<double> avgDailyFinancialCost = const Value.absent(),
                Value<DateTime?> lastRelapseDate = const Value.absent(),
                Value<bool> isTracked = const Value.absent(),
              }) => AddictionItemsCompanion(
                id: id,
                name: name,
                iconName: iconName,
                currentStreakSeconds: currentStreakSeconds,
                longestStreakSeconds: longestStreakSeconds,
                avgMinutesWastedPerDay: avgMinutesWastedPerDay,
                avgDailyFinancialCost: avgDailyFinancialCost,
                lastRelapseDate: lastRelapseDate,
                isTracked: isTracked,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String iconName,
                Value<int> currentStreakSeconds = const Value.absent(),
                Value<int> longestStreakSeconds = const Value.absent(),
                Value<int> avgMinutesWastedPerDay = const Value.absent(),
                Value<double> avgDailyFinancialCost = const Value.absent(),
                Value<DateTime?> lastRelapseDate = const Value.absent(),
                Value<bool> isTracked = const Value.absent(),
              }) => AddictionItemsCompanion.insert(
                id: id,
                name: name,
                iconName: iconName,
                currentStreakSeconds: currentStreakSeconds,
                longestStreakSeconds: longestStreakSeconds,
                avgMinutesWastedPerDay: avgMinutesWastedPerDay,
                avgDailyFinancialCost: avgDailyFinancialCost,
                lastRelapseDate: lastRelapseDate,
                isTracked: isTracked,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AddictionItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AddictionItemsTable,
      AddictionItem,
      $$AddictionItemsTableFilterComposer,
      $$AddictionItemsTableOrderingComposer,
      $$AddictionItemsTableAnnotationComposer,
      $$AddictionItemsTableCreateCompanionBuilder,
      $$AddictionItemsTableUpdateCompanionBuilder,
      (
        AddictionItem,
        BaseReferences<_$AppDatabase, $AddictionItemsTable, AddictionItem>,
      ),
      AddictionItem,
      PrefetchHooks Function()
    >;
typedef $$AIQuestsTableCreateCompanionBuilder =
    AIQuestsCompanion Function({
      Value<int> id,
      required String title,
      required String description,
      Value<int> xpReward,
      Value<bool> isCompleted,
      required DateTime assignedDate,
    });
typedef $$AIQuestsTableUpdateCompanionBuilder =
    AIQuestsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> description,
      Value<int> xpReward,
      Value<bool> isCompleted,
      Value<DateTime> assignedDate,
    });

class $$AIQuestsTableFilterComposer
    extends Composer<_$AppDatabase, $AIQuestsTable> {
  $$AIQuestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xpReward => $composableBuilder(
    column: $table.xpReward,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get assignedDate => $composableBuilder(
    column: $table.assignedDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AIQuestsTableOrderingComposer
    extends Composer<_$AppDatabase, $AIQuestsTable> {
  $$AIQuestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xpReward => $composableBuilder(
    column: $table.xpReward,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get assignedDate => $composableBuilder(
    column: $table.assignedDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AIQuestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AIQuestsTable> {
  $$AIQuestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get xpReward =>
      $composableBuilder(column: $table.xpReward, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get assignedDate => $composableBuilder(
    column: $table.assignedDate,
    builder: (column) => column,
  );
}

class $$AIQuestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AIQuestsTable,
          AIQuest,
          $$AIQuestsTableFilterComposer,
          $$AIQuestsTableOrderingComposer,
          $$AIQuestsTableAnnotationComposer,
          $$AIQuestsTableCreateCompanionBuilder,
          $$AIQuestsTableUpdateCompanionBuilder,
          (AIQuest, BaseReferences<_$AppDatabase, $AIQuestsTable, AIQuest>),
          AIQuest,
          PrefetchHooks Function()
        > {
  $$AIQuestsTableTableManager(_$AppDatabase db, $AIQuestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AIQuestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AIQuestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AIQuestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> xpReward = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime> assignedDate = const Value.absent(),
              }) => AIQuestsCompanion(
                id: id,
                title: title,
                description: description,
                xpReward: xpReward,
                isCompleted: isCompleted,
                assignedDate: assignedDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String description,
                Value<int> xpReward = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                required DateTime assignedDate,
              }) => AIQuestsCompanion.insert(
                id: id,
                title: title,
                description: description,
                xpReward: xpReward,
                isCompleted: isCompleted,
                assignedDate: assignedDate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AIQuestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AIQuestsTable,
      AIQuest,
      $$AIQuestsTableFilterComposer,
      $$AIQuestsTableOrderingComposer,
      $$AIQuestsTableAnnotationComposer,
      $$AIQuestsTableCreateCompanionBuilder,
      $$AIQuestsTableUpdateCompanionBuilder,
      (AIQuest, BaseReferences<_$AppDatabase, $AIQuestsTable, AIQuest>),
      AIQuest,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HunterProfilesTableTableManager get hunterProfiles =>
      $$HunterProfilesTableTableManager(_db, _db.hunterProfiles);
  $$AddictionItemsTableTableManager get addictionItems =>
      $$AddictionItemsTableTableManager(_db, _db.addictionItems);
  $$AIQuestsTableTableManager get aIQuests =>
      $$AIQuestsTableTableManager(_db, _db.aIQuests);
}
