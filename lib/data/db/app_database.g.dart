// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nicknameMeta = const VerificationMeta(
    'nickname',
  );
  @override
  late final GeneratedColumn<String> nickname = GeneratedColumn<String>(
    'nickname',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAdultConfirmedMeta = const VerificationMeta(
    'isAdultConfirmed',
  );
  @override
  late final GeneratedColumn<bool> isAdultConfirmed = GeneratedColumn<bool>(
    'is_adult_confirmed',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_adult_confirmed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _favouriteExcuseMeta = const VerificationMeta(
    'favouriteExcuse',
  );
  @override
  late final GeneratedColumn<String> favouriteExcuse = GeneratedColumn<String>(
    'favourite_excuse',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heatLevelMeta = const VerificationMeta(
    'heatLevel',
  );
  @override
  late final GeneratedColumn<String> heatLevel = GeneratedColumn<String>(
    'heat_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nickname,
    isAdultConfirmed,
    goal,
    favouriteExcuse,
    heatLevel,
    languageCode,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nickname')) {
      context.handle(
        _nicknameMeta,
        nickname.isAcceptableOrUnknown(data['nickname']!, _nicknameMeta),
      );
    }
    if (data.containsKey('is_adult_confirmed')) {
      context.handle(
        _isAdultConfirmedMeta,
        isAdultConfirmed.isAcceptableOrUnknown(
          data['is_adult_confirmed']!,
          _isAdultConfirmedMeta,
        ),
      );
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    }
    if (data.containsKey('favourite_excuse')) {
      context.handle(
        _favouriteExcuseMeta,
        favouriteExcuse.isAcceptableOrUnknown(
          data['favourite_excuse']!,
          _favouriteExcuseMeta,
        ),
      );
    }
    if (data.containsKey('heat_level')) {
      context.handle(
        _heatLevelMeta,
        heatLevel.isAcceptableOrUnknown(data['heat_level']!, _heatLevelMeta),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nickname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nickname'],
      ),
      isAdultConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_adult_confirmed'],
      ),
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      ),
      favouriteExcuse: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}favourite_excuse'],
      ),
      heatLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}heat_level'],
      ),
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String? nickname;
  final bool? isAdultConfirmed;
  final String? goal;
  final String? favouriteExcuse;

  /// 'mild' | 'spicy' (heat level chosen in onboarding, Slice 2/3).
  final String? heatLevel;

  /// 'en' | 'ta' | 'tanglish' (Slice 2/3).
  final String? languageCode;
  final DateTime createdAt;
  const UserProfile({
    required this.id,
    this.nickname,
    this.isAdultConfirmed,
    this.goal,
    this.favouriteExcuse,
    this.heatLevel,
    this.languageCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nickname != null) {
      map['nickname'] = Variable<String>(nickname);
    }
    if (!nullToAbsent || isAdultConfirmed != null) {
      map['is_adult_confirmed'] = Variable<bool>(isAdultConfirmed);
    }
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<String>(goal);
    }
    if (!nullToAbsent || favouriteExcuse != null) {
      map['favourite_excuse'] = Variable<String>(favouriteExcuse);
    }
    if (!nullToAbsent || heatLevel != null) {
      map['heat_level'] = Variable<String>(heatLevel);
    }
    if (!nullToAbsent || languageCode != null) {
      map['language_code'] = Variable<String>(languageCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      nickname: nickname == null && nullToAbsent
          ? const Value.absent()
          : Value(nickname),
      isAdultConfirmed: isAdultConfirmed == null && nullToAbsent
          ? const Value.absent()
          : Value(isAdultConfirmed),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      favouriteExcuse: favouriteExcuse == null && nullToAbsent
          ? const Value.absent()
          : Value(favouriteExcuse),
      heatLevel: heatLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(heatLevel),
      languageCode: languageCode == null && nullToAbsent
          ? const Value.absent()
          : Value(languageCode),
      createdAt: Value(createdAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      nickname: serializer.fromJson<String?>(json['nickname']),
      isAdultConfirmed: serializer.fromJson<bool?>(json['isAdultConfirmed']),
      goal: serializer.fromJson<String?>(json['goal']),
      favouriteExcuse: serializer.fromJson<String?>(json['favouriteExcuse']),
      heatLevel: serializer.fromJson<String?>(json['heatLevel']),
      languageCode: serializer.fromJson<String?>(json['languageCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nickname': serializer.toJson<String?>(nickname),
      'isAdultConfirmed': serializer.toJson<bool?>(isAdultConfirmed),
      'goal': serializer.toJson<String?>(goal),
      'favouriteExcuse': serializer.toJson<String?>(favouriteExcuse),
      'heatLevel': serializer.toJson<String?>(heatLevel),
      'languageCode': serializer.toJson<String?>(languageCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserProfile copyWith({
    int? id,
    Value<String?> nickname = const Value.absent(),
    Value<bool?> isAdultConfirmed = const Value.absent(),
    Value<String?> goal = const Value.absent(),
    Value<String?> favouriteExcuse = const Value.absent(),
    Value<String?> heatLevel = const Value.absent(),
    Value<String?> languageCode = const Value.absent(),
    DateTime? createdAt,
  }) => UserProfile(
    id: id ?? this.id,
    nickname: nickname.present ? nickname.value : this.nickname,
    isAdultConfirmed: isAdultConfirmed.present
        ? isAdultConfirmed.value
        : this.isAdultConfirmed,
    goal: goal.present ? goal.value : this.goal,
    favouriteExcuse: favouriteExcuse.present
        ? favouriteExcuse.value
        : this.favouriteExcuse,
    heatLevel: heatLevel.present ? heatLevel.value : this.heatLevel,
    languageCode: languageCode.present ? languageCode.value : this.languageCode,
    createdAt: createdAt ?? this.createdAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      nickname: data.nickname.present ? data.nickname.value : this.nickname,
      isAdultConfirmed: data.isAdultConfirmed.present
          ? data.isAdultConfirmed.value
          : this.isAdultConfirmed,
      goal: data.goal.present ? data.goal.value : this.goal,
      favouriteExcuse: data.favouriteExcuse.present
          ? data.favouriteExcuse.value
          : this.favouriteExcuse,
      heatLevel: data.heatLevel.present ? data.heatLevel.value : this.heatLevel,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('nickname: $nickname, ')
          ..write('isAdultConfirmed: $isAdultConfirmed, ')
          ..write('goal: $goal, ')
          ..write('favouriteExcuse: $favouriteExcuse, ')
          ..write('heatLevel: $heatLevel, ')
          ..write('languageCode: $languageCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nickname,
    isAdultConfirmed,
    goal,
    favouriteExcuse,
    heatLevel,
    languageCode,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.nickname == this.nickname &&
          other.isAdultConfirmed == this.isAdultConfirmed &&
          other.goal == this.goal &&
          other.favouriteExcuse == this.favouriteExcuse &&
          other.heatLevel == this.heatLevel &&
          other.languageCode == this.languageCode &&
          other.createdAt == this.createdAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String?> nickname;
  final Value<bool?> isAdultConfirmed;
  final Value<String?> goal;
  final Value<String?> favouriteExcuse;
  final Value<String?> heatLevel;
  final Value<String?> languageCode;
  final Value<DateTime> createdAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.nickname = const Value.absent(),
    this.isAdultConfirmed = const Value.absent(),
    this.goal = const Value.absent(),
    this.favouriteExcuse = const Value.absent(),
    this.heatLevel = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.nickname = const Value.absent(),
    this.isAdultConfirmed = const Value.absent(),
    this.goal = const Value.absent(),
    this.favouriteExcuse = const Value.absent(),
    this.heatLevel = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? nickname,
    Expression<bool>? isAdultConfirmed,
    Expression<String>? goal,
    Expression<String>? favouriteExcuse,
    Expression<String>? heatLevel,
    Expression<String>? languageCode,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nickname != null) 'nickname': nickname,
      if (isAdultConfirmed != null) 'is_adult_confirmed': isAdultConfirmed,
      if (goal != null) 'goal': goal,
      if (favouriteExcuse != null) 'favourite_excuse': favouriteExcuse,
      if (heatLevel != null) 'heat_level': heatLevel,
      if (languageCode != null) 'language_code': languageCode,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String?>? nickname,
    Value<bool?>? isAdultConfirmed,
    Value<String?>? goal,
    Value<String?>? favouriteExcuse,
    Value<String?>? heatLevel,
    Value<String?>? languageCode,
    Value<DateTime>? createdAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      isAdultConfirmed: isAdultConfirmed ?? this.isAdultConfirmed,
      goal: goal ?? this.goal,
      favouriteExcuse: favouriteExcuse ?? this.favouriteExcuse,
      heatLevel: heatLevel ?? this.heatLevel,
      languageCode: languageCode ?? this.languageCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nickname.present) {
      map['nickname'] = Variable<String>(nickname.value);
    }
    if (isAdultConfirmed.present) {
      map['is_adult_confirmed'] = Variable<bool>(isAdultConfirmed.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (favouriteExcuse.present) {
      map['favourite_excuse'] = Variable<String>(favouriteExcuse.value);
    }
    if (heatLevel.present) {
      map['heat_level'] = Variable<String>(heatLevel.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('nickname: $nickname, ')
          ..write('isAdultConfirmed: $isAdultConfirmed, ')
          ..write('goal: $goal, ')
          ..write('favouriteExcuse: $favouriteExcuse, ')
          ..write('heatLevel: $heatLevel, ')
          ..write('languageCode: $languageCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BlockRulesTable extends BlockRules
    with TableInfo<$BlockRulesTable, BlockRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlockRulesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appLabelMeta = const VerificationMeta(
    'appLabel',
  );
  @override
  late final GeneratedColumn<String> appLabel = GeneratedColumn<String>(
    'app_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyLimitMinutesMeta = const VerificationMeta(
    'dailyLimitMinutes',
  );
  @override
  late final GeneratedColumn<int> dailyLimitMinutes = GeneratedColumn<int>(
    'daily_limit_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    packageName,
    appLabel,
    dailyLimitMinutes,
    enabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'block_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlockRule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('app_label')) {
      context.handle(
        _appLabelMeta,
        appLabel.isAcceptableOrUnknown(data['app_label']!, _appLabelMeta),
      );
    }
    if (data.containsKey('daily_limit_minutes')) {
      context.handle(
        _dailyLimitMinutesMeta,
        dailyLimitMinutes.isAcceptableOrUnknown(
          data['daily_limit_minutes']!,
          _dailyLimitMinutesMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlockRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlockRule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      appLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_label'],
      ),
      dailyLimitMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_limit_minutes'],
      ),
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BlockRulesTable createAlias(String alias) {
    return $BlockRulesTable(attachedDatabase, alias);
  }
}

class BlockRule extends DataClass implements Insertable<BlockRule> {
  final int id;
  final String packageName;
  final String? appLabel;

  /// Null = no daily limit set for this app yet.
  final int? dailyLimitMinutes;
  final bool enabled;
  final DateTime createdAt;
  const BlockRule({
    required this.id,
    required this.packageName,
    this.appLabel,
    this.dailyLimitMinutes,
    required this.enabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['package_name'] = Variable<String>(packageName);
    if (!nullToAbsent || appLabel != null) {
      map['app_label'] = Variable<String>(appLabel);
    }
    if (!nullToAbsent || dailyLimitMinutes != null) {
      map['daily_limit_minutes'] = Variable<int>(dailyLimitMinutes);
    }
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BlockRulesCompanion toCompanion(bool nullToAbsent) {
    return BlockRulesCompanion(
      id: Value(id),
      packageName: Value(packageName),
      appLabel: appLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(appLabel),
      dailyLimitMinutes: dailyLimitMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyLimitMinutes),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
    );
  }

  factory BlockRule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlockRule(
      id: serializer.fromJson<int>(json['id']),
      packageName: serializer.fromJson<String>(json['packageName']),
      appLabel: serializer.fromJson<String?>(json['appLabel']),
      dailyLimitMinutes: serializer.fromJson<int?>(json['dailyLimitMinutes']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'packageName': serializer.toJson<String>(packageName),
      'appLabel': serializer.toJson<String?>(appLabel),
      'dailyLimitMinutes': serializer.toJson<int?>(dailyLimitMinutes),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BlockRule copyWith({
    int? id,
    String? packageName,
    Value<String?> appLabel = const Value.absent(),
    Value<int?> dailyLimitMinutes = const Value.absent(),
    bool? enabled,
    DateTime? createdAt,
  }) => BlockRule(
    id: id ?? this.id,
    packageName: packageName ?? this.packageName,
    appLabel: appLabel.present ? appLabel.value : this.appLabel,
    dailyLimitMinutes: dailyLimitMinutes.present
        ? dailyLimitMinutes.value
        : this.dailyLimitMinutes,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
  );
  BlockRule copyWithCompanion(BlockRulesCompanion data) {
    return BlockRule(
      id: data.id.present ? data.id.value : this.id,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      appLabel: data.appLabel.present ? data.appLabel.value : this.appLabel,
      dailyLimitMinutes: data.dailyLimitMinutes.present
          ? data.dailyLimitMinutes.value
          : this.dailyLimitMinutes,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlockRule(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('appLabel: $appLabel, ')
          ..write('dailyLimitMinutes: $dailyLimitMinutes, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    packageName,
    appLabel,
    dailyLimitMinutes,
    enabled,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlockRule &&
          other.id == this.id &&
          other.packageName == this.packageName &&
          other.appLabel == this.appLabel &&
          other.dailyLimitMinutes == this.dailyLimitMinutes &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt);
}

class BlockRulesCompanion extends UpdateCompanion<BlockRule> {
  final Value<int> id;
  final Value<String> packageName;
  final Value<String?> appLabel;
  final Value<int?> dailyLimitMinutes;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  const BlockRulesCompanion({
    this.id = const Value.absent(),
    this.packageName = const Value.absent(),
    this.appLabel = const Value.absent(),
    this.dailyLimitMinutes = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BlockRulesCompanion.insert({
    this.id = const Value.absent(),
    required String packageName,
    this.appLabel = const Value.absent(),
    this.dailyLimitMinutes = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : packageName = Value(packageName);
  static Insertable<BlockRule> custom({
    Expression<int>? id,
    Expression<String>? packageName,
    Expression<String>? appLabel,
    Expression<int>? dailyLimitMinutes,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (packageName != null) 'package_name': packageName,
      if (appLabel != null) 'app_label': appLabel,
      if (dailyLimitMinutes != null) 'daily_limit_minutes': dailyLimitMinutes,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BlockRulesCompanion copyWith({
    Value<int>? id,
    Value<String>? packageName,
    Value<String?>? appLabel,
    Value<int?>? dailyLimitMinutes,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
  }) {
    return BlockRulesCompanion(
      id: id ?? this.id,
      packageName: packageName ?? this.packageName,
      appLabel: appLabel ?? this.appLabel,
      dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (appLabel.present) {
      map['app_label'] = Variable<String>(appLabel.value);
    }
    if (dailyLimitMinutes.present) {
      map['daily_limit_minutes'] = Variable<int>(dailyLimitMinutes.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlockRulesCompanion(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('appLabel: $appLabel, ')
          ..write('dailyLimitMinutes: $dailyLimitMinutes, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startMinuteOfDayMeta = const VerificationMeta(
    'startMinuteOfDay',
  );
  @override
  late final GeneratedColumn<int> startMinuteOfDay = GeneratedColumn<int>(
    'start_minute_of_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endMinuteOfDayMeta = const VerificationMeta(
    'endMinuteOfDay',
  );
  @override
  late final GeneratedColumn<int> endMinuteOfDay = GeneratedColumn<int>(
    'end_minute_of_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weekdaysMaskMeta = const VerificationMeta(
    'weekdaysMask',
  );
  @override
  late final GeneratedColumn<int> weekdaysMask = GeneratedColumn<int>(
    'weekdays_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    startMinuteOfDay,
    endMinuteOfDay,
    weekdaysMask,
    enabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Task> instance, {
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
    if (data.containsKey('start_minute_of_day')) {
      context.handle(
        _startMinuteOfDayMeta,
        startMinuteOfDay.isAcceptableOrUnknown(
          data['start_minute_of_day']!,
          _startMinuteOfDayMeta,
        ),
      );
    }
    if (data.containsKey('end_minute_of_day')) {
      context.handle(
        _endMinuteOfDayMeta,
        endMinuteOfDay.isAcceptableOrUnknown(
          data['end_minute_of_day']!,
          _endMinuteOfDayMeta,
        ),
      );
    }
    if (data.containsKey('weekdays_mask')) {
      context.handle(
        _weekdaysMaskMeta,
        weekdaysMask.isAcceptableOrUnknown(
          data['weekdays_mask']!,
          _weekdaysMaskMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      startMinuteOfDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minute_of_day'],
      ),
      endMinuteOfDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minute_of_day'],
      ),
      weekdaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays_mask'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class Task extends DataClass implements Insertable<Task> {
  final int id;
  final String title;

  /// Minutes since midnight, null until Slice 5 scheduling is built.
  final int? startMinuteOfDay;
  final int? endMinuteOfDay;

  /// Bitmask Mon=1 .. Sun=64; 0 = one-off (Slice 5).
  final int weekdaysMask;
  final bool enabled;
  final DateTime createdAt;
  const Task({
    required this.id,
    required this.title,
    this.startMinuteOfDay,
    this.endMinuteOfDay,
    required this.weekdaysMask,
    required this.enabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || startMinuteOfDay != null) {
      map['start_minute_of_day'] = Variable<int>(startMinuteOfDay);
    }
    if (!nullToAbsent || endMinuteOfDay != null) {
      map['end_minute_of_day'] = Variable<int>(endMinuteOfDay);
    }
    map['weekdays_mask'] = Variable<int>(weekdaysMask);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      title: Value(title),
      startMinuteOfDay: startMinuteOfDay == null && nullToAbsent
          ? const Value.absent()
          : Value(startMinuteOfDay),
      endMinuteOfDay: endMinuteOfDay == null && nullToAbsent
          ? const Value.absent()
          : Value(endMinuteOfDay),
      weekdaysMask: Value(weekdaysMask),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
    );
  }

  factory Task.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      startMinuteOfDay: serializer.fromJson<int?>(json['startMinuteOfDay']),
      endMinuteOfDay: serializer.fromJson<int?>(json['endMinuteOfDay']),
      weekdaysMask: serializer.fromJson<int>(json['weekdaysMask']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'startMinuteOfDay': serializer.toJson<int?>(startMinuteOfDay),
      'endMinuteOfDay': serializer.toJson<int?>(endMinuteOfDay),
      'weekdaysMask': serializer.toJson<int>(weekdaysMask),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Task copyWith({
    int? id,
    String? title,
    Value<int?> startMinuteOfDay = const Value.absent(),
    Value<int?> endMinuteOfDay = const Value.absent(),
    int? weekdaysMask,
    bool? enabled,
    DateTime? createdAt,
  }) => Task(
    id: id ?? this.id,
    title: title ?? this.title,
    startMinuteOfDay: startMinuteOfDay.present
        ? startMinuteOfDay.value
        : this.startMinuteOfDay,
    endMinuteOfDay: endMinuteOfDay.present
        ? endMinuteOfDay.value
        : this.endMinuteOfDay,
    weekdaysMask: weekdaysMask ?? this.weekdaysMask,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
  );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      startMinuteOfDay: data.startMinuteOfDay.present
          ? data.startMinuteOfDay.value
          : this.startMinuteOfDay,
      endMinuteOfDay: data.endMinuteOfDay.present
          ? data.endMinuteOfDay.value
          : this.endMinuteOfDay,
      weekdaysMask: data.weekdaysMask.present
          ? data.weekdaysMask.value
          : this.weekdaysMask,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startMinuteOfDay: $startMinuteOfDay, ')
          ..write('endMinuteOfDay: $endMinuteOfDay, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    startMinuteOfDay,
    endMinuteOfDay,
    weekdaysMask,
    enabled,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.id == this.id &&
          other.title == this.title &&
          other.startMinuteOfDay == this.startMinuteOfDay &&
          other.endMinuteOfDay == this.endMinuteOfDay &&
          other.weekdaysMask == this.weekdaysMask &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<int> id;
  final Value<String> title;
  final Value<int?> startMinuteOfDay;
  final Value<int?> endMinuteOfDay;
  final Value<int> weekdaysMask;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.startMinuteOfDay = const Value.absent(),
    this.endMinuteOfDay = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TasksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.startMinuteOfDay = const Value.absent(),
    this.endMinuteOfDay = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : title = Value(title);
  static Insertable<Task> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? startMinuteOfDay,
    Expression<int>? endMinuteOfDay,
    Expression<int>? weekdaysMask,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (startMinuteOfDay != null) 'start_minute_of_day': startMinuteOfDay,
      if (endMinuteOfDay != null) 'end_minute_of_day': endMinuteOfDay,
      if (weekdaysMask != null) 'weekdays_mask': weekdaysMask,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TasksCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int?>? startMinuteOfDay,
    Value<int?>? endMinuteOfDay,
    Value<int>? weekdaysMask,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      startMinuteOfDay: startMinuteOfDay ?? this.startMinuteOfDay,
      endMinuteOfDay: endMinuteOfDay ?? this.endMinuteOfDay,
      weekdaysMask: weekdaysMask ?? this.weekdaysMask,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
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
    if (startMinuteOfDay.present) {
      map['start_minute_of_day'] = Variable<int>(startMinuteOfDay.value);
    }
    if (endMinuteOfDay.present) {
      map['end_minute_of_day'] = Variable<int>(endMinuteOfDay.value);
    }
    if (weekdaysMask.present) {
      map['weekdays_mask'] = Variable<int>(weekdaysMask.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startMinuteOfDay: $startMinuteOfDay, ')
          ..write('endMinuteOfDay: $endMinuteOfDay, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $UsageSnapshotsTable extends UsageSnapshots
    with TableInfo<$UsageSnapshotsTable, UsageSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsageSnapshotsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usageDateMeta = const VerificationMeta(
    'usageDate',
  );
  @override
  late final GeneratedColumn<String> usageDate = GeneratedColumn<String>(
    'usage_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usageMinutesMeta = const VerificationMeta(
    'usageMinutes',
  );
  @override
  late final GeneratedColumn<int> usageMinutes = GeneratedColumn<int>(
    'usage_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    packageName,
    usageDate,
    usageMinutes,
    capturedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usage_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsageSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('usage_date')) {
      context.handle(
        _usageDateMeta,
        usageDate.isAcceptableOrUnknown(data['usage_date']!, _usageDateMeta),
      );
    } else if (isInserting) {
      context.missing(_usageDateMeta);
    }
    if (data.containsKey('usage_minutes')) {
      context.handle(
        _usageMinutesMeta,
        usageMinutes.isAcceptableOrUnknown(
          data['usage_minutes']!,
          _usageMinutesMeta,
        ),
      );
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UsageSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsageSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      usageDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usage_date'],
      )!,
      usageMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usage_minutes'],
      )!,
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
    );
  }

  @override
  $UsageSnapshotsTable createAlias(String alias) {
    return $UsageSnapshotsTable(attachedDatabase, alias);
  }
}

class UsageSnapshot extends DataClass implements Insertable<UsageSnapshot> {
  final int id;
  final String packageName;

  /// Local date as yyyy-MM-dd.
  final String usageDate;
  final int usageMinutes;
  final DateTime capturedAt;
  const UsageSnapshot({
    required this.id,
    required this.packageName,
    required this.usageDate,
    required this.usageMinutes,
    required this.capturedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['package_name'] = Variable<String>(packageName);
    map['usage_date'] = Variable<String>(usageDate);
    map['usage_minutes'] = Variable<int>(usageMinutes);
    map['captured_at'] = Variable<DateTime>(capturedAt);
    return map;
  }

  UsageSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return UsageSnapshotsCompanion(
      id: Value(id),
      packageName: Value(packageName),
      usageDate: Value(usageDate),
      usageMinutes: Value(usageMinutes),
      capturedAt: Value(capturedAt),
    );
  }

  factory UsageSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsageSnapshot(
      id: serializer.fromJson<int>(json['id']),
      packageName: serializer.fromJson<String>(json['packageName']),
      usageDate: serializer.fromJson<String>(json['usageDate']),
      usageMinutes: serializer.fromJson<int>(json['usageMinutes']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'packageName': serializer.toJson<String>(packageName),
      'usageDate': serializer.toJson<String>(usageDate),
      'usageMinutes': serializer.toJson<int>(usageMinutes),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
    };
  }

  UsageSnapshot copyWith({
    int? id,
    String? packageName,
    String? usageDate,
    int? usageMinutes,
    DateTime? capturedAt,
  }) => UsageSnapshot(
    id: id ?? this.id,
    packageName: packageName ?? this.packageName,
    usageDate: usageDate ?? this.usageDate,
    usageMinutes: usageMinutes ?? this.usageMinutes,
    capturedAt: capturedAt ?? this.capturedAt,
  );
  UsageSnapshot copyWithCompanion(UsageSnapshotsCompanion data) {
    return UsageSnapshot(
      id: data.id.present ? data.id.value : this.id,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      usageDate: data.usageDate.present ? data.usageDate.value : this.usageDate,
      usageMinutes: data.usageMinutes.present
          ? data.usageMinutes.value
          : this.usageMinutes,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsageSnapshot(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('usageDate: $usageDate, ')
          ..write('usageMinutes: $usageMinutes, ')
          ..write('capturedAt: $capturedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, packageName, usageDate, usageMinutes, capturedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsageSnapshot &&
          other.id == this.id &&
          other.packageName == this.packageName &&
          other.usageDate == this.usageDate &&
          other.usageMinutes == this.usageMinutes &&
          other.capturedAt == this.capturedAt);
}

class UsageSnapshotsCompanion extends UpdateCompanion<UsageSnapshot> {
  final Value<int> id;
  final Value<String> packageName;
  final Value<String> usageDate;
  final Value<int> usageMinutes;
  final Value<DateTime> capturedAt;
  const UsageSnapshotsCompanion({
    this.id = const Value.absent(),
    this.packageName = const Value.absent(),
    this.usageDate = const Value.absent(),
    this.usageMinutes = const Value.absent(),
    this.capturedAt = const Value.absent(),
  });
  UsageSnapshotsCompanion.insert({
    this.id = const Value.absent(),
    required String packageName,
    required String usageDate,
    this.usageMinutes = const Value.absent(),
    this.capturedAt = const Value.absent(),
  }) : packageName = Value(packageName),
       usageDate = Value(usageDate);
  static Insertable<UsageSnapshot> custom({
    Expression<int>? id,
    Expression<String>? packageName,
    Expression<String>? usageDate,
    Expression<int>? usageMinutes,
    Expression<DateTime>? capturedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (packageName != null) 'package_name': packageName,
      if (usageDate != null) 'usage_date': usageDate,
      if (usageMinutes != null) 'usage_minutes': usageMinutes,
      if (capturedAt != null) 'captured_at': capturedAt,
    });
  }

  UsageSnapshotsCompanion copyWith({
    Value<int>? id,
    Value<String>? packageName,
    Value<String>? usageDate,
    Value<int>? usageMinutes,
    Value<DateTime>? capturedAt,
  }) {
    return UsageSnapshotsCompanion(
      id: id ?? this.id,
      packageName: packageName ?? this.packageName,
      usageDate: usageDate ?? this.usageDate,
      usageMinutes: usageMinutes ?? this.usageMinutes,
      capturedAt: capturedAt ?? this.capturedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (usageDate.present) {
      map['usage_date'] = Variable<String>(usageDate.value);
    }
    if (usageMinutes.present) {
      map['usage_minutes'] = Variable<int>(usageMinutes.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsageSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('usageDate: $usageDate, ')
          ..write('usageMinutes: $usageMinutes, ')
          ..write('capturedAt: $capturedAt')
          ..write(')'))
        .toString();
  }
}

class $ExcusesTable extends Excuses with TableInfo<$ExcusesTable, Excuse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExcusesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _excuseTextMeta = const VerificationMeta(
    'excuseText',
  );
  @override
  late final GeneratedColumn<String> excuseText = GeneratedColumn<String>(
    'excuse_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verdictMeta = const VerificationMeta(
    'verdict',
  );
  @override
  late final GeneratedColumn<String> verdict = GeneratedColumn<String>(
    'verdict',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantedMinutesMeta = const VerificationMeta(
    'grantedMinutes',
  );
  @override
  late final GeneratedColumn<int> grantedMinutes = GeneratedColumn<int>(
    'granted_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    packageName,
    excuseText,
    verdict,
    grantedMinutes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'excuses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Excuse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    }
    if (data.containsKey('excuse_text')) {
      context.handle(
        _excuseTextMeta,
        excuseText.isAcceptableOrUnknown(data['excuse_text']!, _excuseTextMeta),
      );
    } else if (isInserting) {
      context.missing(_excuseTextMeta);
    }
    if (data.containsKey('verdict')) {
      context.handle(
        _verdictMeta,
        verdict.isAcceptableOrUnknown(data['verdict']!, _verdictMeta),
      );
    } else if (isInserting) {
      context.missing(_verdictMeta);
    }
    if (data.containsKey('granted_minutes')) {
      context.handle(
        _grantedMinutesMeta,
        grantedMinutes.isAcceptableOrUnknown(
          data['granted_minutes']!,
          _grantedMinutesMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Excuse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Excuse(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      ),
      excuseText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}excuse_text'],
      )!,
      verdict: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verdict'],
      )!,
      grantedMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}granted_minutes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ExcusesTable createAlias(String alias) {
    return $ExcusesTable(attachedDatabase, alias);
  }
}

class Excuse extends DataClass implements Insertable<Excuse> {
  final int id;
  final String? packageName;
  final String excuseText;

  /// 'good' | 'weak' | 'self-harm' | 'open-anyway' (Slice 8/10).
  final String verdict;
  final int? grantedMinutes;
  final DateTime createdAt;
  const Excuse({
    required this.id,
    this.packageName,
    required this.excuseText,
    required this.verdict,
    this.grantedMinutes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || packageName != null) {
      map['package_name'] = Variable<String>(packageName);
    }
    map['excuse_text'] = Variable<String>(excuseText);
    map['verdict'] = Variable<String>(verdict);
    if (!nullToAbsent || grantedMinutes != null) {
      map['granted_minutes'] = Variable<int>(grantedMinutes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExcusesCompanion toCompanion(bool nullToAbsent) {
    return ExcusesCompanion(
      id: Value(id),
      packageName: packageName == null && nullToAbsent
          ? const Value.absent()
          : Value(packageName),
      excuseText: Value(excuseText),
      verdict: Value(verdict),
      grantedMinutes: grantedMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(grantedMinutes),
      createdAt: Value(createdAt),
    );
  }

  factory Excuse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Excuse(
      id: serializer.fromJson<int>(json['id']),
      packageName: serializer.fromJson<String?>(json['packageName']),
      excuseText: serializer.fromJson<String>(json['excuseText']),
      verdict: serializer.fromJson<String>(json['verdict']),
      grantedMinutes: serializer.fromJson<int?>(json['grantedMinutes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'packageName': serializer.toJson<String?>(packageName),
      'excuseText': serializer.toJson<String>(excuseText),
      'verdict': serializer.toJson<String>(verdict),
      'grantedMinutes': serializer.toJson<int?>(grantedMinutes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Excuse copyWith({
    int? id,
    Value<String?> packageName = const Value.absent(),
    String? excuseText,
    String? verdict,
    Value<int?> grantedMinutes = const Value.absent(),
    DateTime? createdAt,
  }) => Excuse(
    id: id ?? this.id,
    packageName: packageName.present ? packageName.value : this.packageName,
    excuseText: excuseText ?? this.excuseText,
    verdict: verdict ?? this.verdict,
    grantedMinutes: grantedMinutes.present
        ? grantedMinutes.value
        : this.grantedMinutes,
    createdAt: createdAt ?? this.createdAt,
  );
  Excuse copyWithCompanion(ExcusesCompanion data) {
    return Excuse(
      id: data.id.present ? data.id.value : this.id,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      excuseText: data.excuseText.present
          ? data.excuseText.value
          : this.excuseText,
      verdict: data.verdict.present ? data.verdict.value : this.verdict,
      grantedMinutes: data.grantedMinutes.present
          ? data.grantedMinutes.value
          : this.grantedMinutes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Excuse(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('excuseText: $excuseText, ')
          ..write('verdict: $verdict, ')
          ..write('grantedMinutes: $grantedMinutes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    packageName,
    excuseText,
    verdict,
    grantedMinutes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Excuse &&
          other.id == this.id &&
          other.packageName == this.packageName &&
          other.excuseText == this.excuseText &&
          other.verdict == this.verdict &&
          other.grantedMinutes == this.grantedMinutes &&
          other.createdAt == this.createdAt);
}

class ExcusesCompanion extends UpdateCompanion<Excuse> {
  final Value<int> id;
  final Value<String?> packageName;
  final Value<String> excuseText;
  final Value<String> verdict;
  final Value<int?> grantedMinutes;
  final Value<DateTime> createdAt;
  const ExcusesCompanion({
    this.id = const Value.absent(),
    this.packageName = const Value.absent(),
    this.excuseText = const Value.absent(),
    this.verdict = const Value.absent(),
    this.grantedMinutes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ExcusesCompanion.insert({
    this.id = const Value.absent(),
    this.packageName = const Value.absent(),
    required String excuseText,
    required String verdict,
    this.grantedMinutes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : excuseText = Value(excuseText),
       verdict = Value(verdict);
  static Insertable<Excuse> custom({
    Expression<int>? id,
    Expression<String>? packageName,
    Expression<String>? excuseText,
    Expression<String>? verdict,
    Expression<int>? grantedMinutes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (packageName != null) 'package_name': packageName,
      if (excuseText != null) 'excuse_text': excuseText,
      if (verdict != null) 'verdict': verdict,
      if (grantedMinutes != null) 'granted_minutes': grantedMinutes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ExcusesCompanion copyWith({
    Value<int>? id,
    Value<String?>? packageName,
    Value<String>? excuseText,
    Value<String>? verdict,
    Value<int?>? grantedMinutes,
    Value<DateTime>? createdAt,
  }) {
    return ExcusesCompanion(
      id: id ?? this.id,
      packageName: packageName ?? this.packageName,
      excuseText: excuseText ?? this.excuseText,
      verdict: verdict ?? this.verdict,
      grantedMinutes: grantedMinutes ?? this.grantedMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (excuseText.present) {
      map['excuse_text'] = Variable<String>(excuseText.value);
    }
    if (verdict.present) {
      map['verdict'] = Variable<String>(verdict.value);
    }
    if (grantedMinutes.present) {
      map['granted_minutes'] = Variable<int>(grantedMinutes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExcusesCompanion(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('excuseText: $excuseText, ')
          ..write('verdict: $verdict, ')
          ..write('grantedMinutes: $grantedMinutes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $StreakEventsTable extends StreakEvents
    with TableInfo<$StreakEventsTable, StreakEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, type, note, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreakEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StreakEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StreakEventsTable createAlias(String alias) {
    return $StreakEventsTable(attachedDatabase, alias);
  }
}

class StreakEvent extends DataClass implements Insertable<StreakEvent> {
  final int id;

  /// 'kept' | 'broken' | 'open-anyway' (Slice 9); free text allowed.
  final String type;
  final String? note;
  final DateTime createdAt;
  const StreakEvent({
    required this.id,
    required this.type,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StreakEventsCompanion toCompanion(bool nullToAbsent) {
    return StreakEventsCompanion(
      id: Value(id),
      type: Value(type),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory StreakEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakEvent(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StreakEvent copyWith({
    int? id,
    String? type,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => StreakEvent(
    id: id ?? this.id,
    type: type ?? this.type,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  StreakEvent copyWithCompanion(StreakEventsCompanion data) {
    return StreakEvent(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakEvent(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakEvent &&
          other.id == this.id &&
          other.type == this.type &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class StreakEventsCompanion extends UpdateCompanion<StreakEvent> {
  final Value<int> id;
  final Value<String> type;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const StreakEventsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StreakEventsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : type = Value(type);
  static Insertable<StreakEvent> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StreakEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<String?>? note,
    Value<DateTime>? createdAt,
  }) {
    return StreakEventsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakEventsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $BlockRulesTable blockRules = $BlockRulesTable(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $UsageSnapshotsTable usageSnapshots = $UsageSnapshotsTable(this);
  late final $ExcusesTable excuses = $ExcusesTable(this);
  late final $StreakEventsTable streakEvents = $StreakEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    blockRules,
    tasks,
    usageSnapshots,
    excuses,
    streakEvents,
  ];
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> nickname,
      Value<bool?> isAdultConfirmed,
      Value<String?> goal,
      Value<String?> favouriteExcuse,
      Value<String?> heatLevel,
      Value<String?> languageCode,
      Value<DateTime> createdAt,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> nickname,
      Value<bool?> isAdultConfirmed,
      Value<String?> goal,
      Value<String?> favouriteExcuse,
      Value<String?> heatLevel,
      Value<String?> languageCode,
      Value<DateTime> createdAt,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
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

  ColumnFilters<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAdultConfirmed => $composableBuilder(
    column: $table.isAdultConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get favouriteExcuse => $composableBuilder(
    column: $table.favouriteExcuse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heatLevel => $composableBuilder(
    column: $table.heatLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAdultConfirmed => $composableBuilder(
    column: $table.isAdultConfirmed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get favouriteExcuse => $composableBuilder(
    column: $table.favouriteExcuse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heatLevel => $composableBuilder(
    column: $table.heatLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nickname =>
      $composableBuilder(column: $table.nickname, builder: (column) => column);

  GeneratedColumn<bool> get isAdultConfirmed => $composableBuilder(
    column: $table.isAdultConfirmed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<String> get favouriteExcuse => $composableBuilder(
    column: $table.favouriteExcuse,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heatLevel =>
      $composableBuilder(column: $table.heatLevel, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nickname = const Value.absent(),
                Value<bool?> isAdultConfirmed = const Value.absent(),
                Value<String?> goal = const Value.absent(),
                Value<String?> favouriteExcuse = const Value.absent(),
                Value<String?> heatLevel = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                nickname: nickname,
                isAdultConfirmed: isAdultConfirmed,
                goal: goal,
                favouriteExcuse: favouriteExcuse,
                heatLevel: heatLevel,
                languageCode: languageCode,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nickname = const Value.absent(),
                Value<bool?> isAdultConfirmed = const Value.absent(),
                Value<String?> goal = const Value.absent(),
                Value<String?> favouriteExcuse = const Value.absent(),
                Value<String?> heatLevel = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                nickname: nickname,
                isAdultConfirmed: isAdultConfirmed,
                goal: goal,
                favouriteExcuse: favouriteExcuse,
                heatLevel: heatLevel,
                languageCode: languageCode,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTable,
                    UserProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$BlockRulesTableCreateCompanionBuilder = BlockRulesCompanion Function({
  Value<int> id,
  required String packageName,
  Value<String?> appLabel,
  Value<int?> dailyLimitMinutes,
  Value<bool> enabled,
  Value<DateTime> createdAt,
});
typedef $$BlockRulesTableUpdateCompanionBuilder = BlockRulesCompanion Function({
  Value<int> id,
  Value<String> packageName,
  Value<String?> appLabel,
  Value<int?> dailyLimitMinutes,
  Value<bool> enabled,
  Value<DateTime> createdAt,
});

class $$BlockRulesTableFilterComposer
    extends Composer<_$AppDatabase, $BlockRulesTable> {
  $$BlockRulesTableFilterComposer({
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

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appLabel => $composableBuilder(
    column: $table.appLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyLimitMinutes => $composableBuilder(
    column: $table.dailyLimitMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BlockRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $BlockRulesTable> {
  $$BlockRulesTableOrderingComposer({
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

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appLabel => $composableBuilder(
    column: $table.appLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyLimitMinutes => $composableBuilder(
    column: $table.dailyLimitMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BlockRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlockRulesTable> {
  $$BlockRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appLabel =>
      $composableBuilder(column: $table.appLabel, builder: (column) => column);

  GeneratedColumn<int> get dailyLimitMinutes => $composableBuilder(
    column: $table.dailyLimitMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BlockRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlockRulesTable,
          BlockRule,
          $$BlockRulesTableFilterComposer,
          $$BlockRulesTableOrderingComposer,
          $$BlockRulesTableAnnotationComposer,
          $$BlockRulesTableCreateCompanionBuilder,
          $$BlockRulesTableUpdateCompanionBuilder,
          (
            BlockRule,
            BaseReferences<_$AppDatabase, $BlockRulesTable, BlockRule>,
          ),
          BlockRule,
          PrefetchHooks Function()
        > {
  $$BlockRulesTableTableManager(_$AppDatabase db, $BlockRulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlockRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlockRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlockRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<String?> appLabel = const Value.absent(),
                Value<int?> dailyLimitMinutes = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BlockRulesCompanion(
                id: id,
                packageName: packageName,
                appLabel: appLabel,
                dailyLimitMinutes: dailyLimitMinutes,
                enabled: enabled,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String packageName,
                Value<String?> appLabel = const Value.absent(),
                Value<int?> dailyLimitMinutes = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BlockRulesCompanion.insert(
                id: id,
                packageName: packageName,
                appLabel: appLabel,
                dailyLimitMinutes: dailyLimitMinutes,
                enabled: enabled,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BlockRulesTable, BlockRule>(table),
                  BaseReferences<_$AppDatabase, $BlockRulesTable, BlockRule>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BlockRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlockRulesTable,
      BlockRule,
      $$BlockRulesTableFilterComposer,
      $$BlockRulesTableOrderingComposer,
      $$BlockRulesTableAnnotationComposer,
      $$BlockRulesTableCreateCompanionBuilder,
      $$BlockRulesTableUpdateCompanionBuilder,
      (BlockRule, BaseReferences<_$AppDatabase, $BlockRulesTable, BlockRule>),
      BlockRule,
      PrefetchHooks Function()
    >;
typedef $$TasksTableCreateCompanionBuilder = TasksCompanion Function({
  Value<int> id,
  required String title,
  Value<int?> startMinuteOfDay,
  Value<int?> endMinuteOfDay,
  Value<int> weekdaysMask,
  Value<bool> enabled,
  Value<DateTime> createdAt,
});
typedef $$TasksTableUpdateCompanionBuilder = TasksCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<int?> startMinuteOfDay,
  Value<int?> endMinuteOfDay,
  Value<int> weekdaysMask,
  Value<bool> enabled,
  Value<DateTime> createdAt,
});

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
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

  ColumnFilters<int> get startMinuteOfDay => $composableBuilder(
    column: $table.startMinuteOfDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinuteOfDay => $composableBuilder(
    column: $table.endMinuteOfDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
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

  ColumnOrderings<int> get startMinuteOfDay => $composableBuilder(
    column: $table.startMinuteOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinuteOfDay => $composableBuilder(
    column: $table.endMinuteOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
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

  GeneratedColumn<int> get startMinuteOfDay => $composableBuilder(
    column: $table.startMinuteOfDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinuteOfDay => $composableBuilder(
    column: $table.endMinuteOfDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          Task,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (Task, BaseReferences<_$AppDatabase, $TasksTable, Task>),
          Task,
          PrefetchHooks Function()
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int?> startMinuteOfDay = const Value.absent(),
                Value<int?> endMinuteOfDay = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                title: title,
                startMinuteOfDay: startMinuteOfDay,
                endMinuteOfDay: endMinuteOfDay,
                weekdaysMask: weekdaysMask,
                enabled: enabled,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<int?> startMinuteOfDay = const Value.absent(),
                Value<int?> endMinuteOfDay = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                title: title,
                startMinuteOfDay: startMinuteOfDay,
                endMinuteOfDay: endMinuteOfDay,
                weekdaysMask: weekdaysMask,
                enabled: enabled,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TasksTable, Task>(table),
                  BaseReferences<_$AppDatabase, $TasksTable, Task>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      Task,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (Task, BaseReferences<_$AppDatabase, $TasksTable, Task>),
      Task,
      PrefetchHooks Function()
    >;
typedef $$UsageSnapshotsTableCreateCompanionBuilder =
    UsageSnapshotsCompanion Function({
      Value<int> id,
      required String packageName,
      required String usageDate,
      Value<int> usageMinutes,
      Value<DateTime> capturedAt,
    });
typedef $$UsageSnapshotsTableUpdateCompanionBuilder =
    UsageSnapshotsCompanion Function({
      Value<int> id,
      Value<String> packageName,
      Value<String> usageDate,
      Value<int> usageMinutes,
      Value<DateTime> capturedAt,
    });

class $$UsageSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $UsageSnapshotsTable> {
  $$UsageSnapshotsTableFilterComposer({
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

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usageDate => $composableBuilder(
    column: $table.usageDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get usageMinutes => $composableBuilder(
    column: $table.usageMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsageSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $UsageSnapshotsTable> {
  $$UsageSnapshotsTableOrderingComposer({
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

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usageDate => $composableBuilder(
    column: $table.usageDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get usageMinutes => $composableBuilder(
    column: $table.usageMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsageSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsageSnapshotsTable> {
  $$UsageSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get usageDate =>
      $composableBuilder(column: $table.usageDate, builder: (column) => column);

  GeneratedColumn<int> get usageMinutes => $composableBuilder(
    column: $table.usageMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );
}

class $$UsageSnapshotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsageSnapshotsTable,
          UsageSnapshot,
          $$UsageSnapshotsTableFilterComposer,
          $$UsageSnapshotsTableOrderingComposer,
          $$UsageSnapshotsTableAnnotationComposer,
          $$UsageSnapshotsTableCreateCompanionBuilder,
          $$UsageSnapshotsTableUpdateCompanionBuilder,
          (
            UsageSnapshot,
            BaseReferences<_$AppDatabase, $UsageSnapshotsTable, UsageSnapshot>,
          ),
          UsageSnapshot,
          PrefetchHooks Function()
        > {
  $$UsageSnapshotsTableTableManager(
    _$AppDatabase db,
    $UsageSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsageSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsageSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsageSnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<String> usageDate = const Value.absent(),
                Value<int> usageMinutes = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
              }) => UsageSnapshotsCompanion(
                id: id,
                packageName: packageName,
                usageDate: usageDate,
                usageMinutes: usageMinutes,
                capturedAt: capturedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String packageName,
                required String usageDate,
                Value<int> usageMinutes = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
              }) => UsageSnapshotsCompanion.insert(
                id: id,
                packageName: packageName,
                usageDate: usageDate,
                usageMinutes: usageMinutes,
                capturedAt: capturedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsageSnapshotsTable, UsageSnapshot>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UsageSnapshotsTable,
                    UsageSnapshot
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsageSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsageSnapshotsTable,
      UsageSnapshot,
      $$UsageSnapshotsTableFilterComposer,
      $$UsageSnapshotsTableOrderingComposer,
      $$UsageSnapshotsTableAnnotationComposer,
      $$UsageSnapshotsTableCreateCompanionBuilder,
      $$UsageSnapshotsTableUpdateCompanionBuilder,
      (
        UsageSnapshot,
        BaseReferences<_$AppDatabase, $UsageSnapshotsTable, UsageSnapshot>,
      ),
      UsageSnapshot,
      PrefetchHooks Function()
    >;
typedef $$ExcusesTableCreateCompanionBuilder = ExcusesCompanion Function({
  Value<int> id,
  Value<String?> packageName,
  required String excuseText,
  required String verdict,
  Value<int?> grantedMinutes,
  Value<DateTime> createdAt,
});
typedef $$ExcusesTableUpdateCompanionBuilder = ExcusesCompanion Function({
  Value<int> id,
  Value<String?> packageName,
  Value<String> excuseText,
  Value<String> verdict,
  Value<int?> grantedMinutes,
  Value<DateTime> createdAt,
});

class $$ExcusesTableFilterComposer
    extends Composer<_$AppDatabase, $ExcusesTable> {
  $$ExcusesTableFilterComposer({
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

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get excuseText => $composableBuilder(
    column: $table.excuseText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verdict => $composableBuilder(
    column: $table.verdict,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grantedMinutes => $composableBuilder(
    column: $table.grantedMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExcusesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExcusesTable> {
  $$ExcusesTableOrderingComposer({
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

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get excuseText => $composableBuilder(
    column: $table.excuseText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verdict => $composableBuilder(
    column: $table.verdict,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grantedMinutes => $composableBuilder(
    column: $table.grantedMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExcusesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExcusesTable> {
  $$ExcusesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get excuseText => $composableBuilder(
    column: $table.excuseText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verdict =>
      $composableBuilder(column: $table.verdict, builder: (column) => column);

  GeneratedColumn<int> get grantedMinutes => $composableBuilder(
    column: $table.grantedMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ExcusesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExcusesTable,
          Excuse,
          $$ExcusesTableFilterComposer,
          $$ExcusesTableOrderingComposer,
          $$ExcusesTableAnnotationComposer,
          $$ExcusesTableCreateCompanionBuilder,
          $$ExcusesTableUpdateCompanionBuilder,
          (Excuse, BaseReferences<_$AppDatabase, $ExcusesTable, Excuse>),
          Excuse,
          PrefetchHooks Function()
        > {
  $$ExcusesTableTableManager(_$AppDatabase db, $ExcusesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExcusesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExcusesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExcusesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> packageName = const Value.absent(),
                Value<String> excuseText = const Value.absent(),
                Value<String> verdict = const Value.absent(),
                Value<int?> grantedMinutes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExcusesCompanion(
                id: id,
                packageName: packageName,
                excuseText: excuseText,
                verdict: verdict,
                grantedMinutes: grantedMinutes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> packageName = const Value.absent(),
                required String excuseText,
                required String verdict,
                Value<int?> grantedMinutes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExcusesCompanion.insert(
                id: id,
                packageName: packageName,
                excuseText: excuseText,
                verdict: verdict,
                grantedMinutes: grantedMinutes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExcusesTable, Excuse>(table),
                  BaseReferences<_$AppDatabase, $ExcusesTable, Excuse>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExcusesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExcusesTable,
      Excuse,
      $$ExcusesTableFilterComposer,
      $$ExcusesTableOrderingComposer,
      $$ExcusesTableAnnotationComposer,
      $$ExcusesTableCreateCompanionBuilder,
      $$ExcusesTableUpdateCompanionBuilder,
      (Excuse, BaseReferences<_$AppDatabase, $ExcusesTable, Excuse>),
      Excuse,
      PrefetchHooks Function()
    >;
typedef $$StreakEventsTableCreateCompanionBuilder =
    StreakEventsCompanion Function({
      Value<int> id,
      required String type,
      Value<String?> note,
      Value<DateTime> createdAt,
    });
typedef $$StreakEventsTableUpdateCompanionBuilder =
    StreakEventsCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<String?> note,
      Value<DateTime> createdAt,
    });

class $$StreakEventsTableFilterComposer
    extends Composer<_$AppDatabase, $StreakEventsTable> {
  $$StreakEventsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreakEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakEventsTable> {
  $$StreakEventsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreakEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakEventsTable> {
  $$StreakEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$StreakEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreakEventsTable,
          StreakEvent,
          $$StreakEventsTableFilterComposer,
          $$StreakEventsTableOrderingComposer,
          $$StreakEventsTableAnnotationComposer,
          $$StreakEventsTableCreateCompanionBuilder,
          $$StreakEventsTableUpdateCompanionBuilder,
          (
            StreakEvent,
            BaseReferences<_$AppDatabase, $StreakEventsTable, StreakEvent>,
          ),
          StreakEvent,
          PrefetchHooks Function()
        > {
  $$StreakEventsTableTableManager(_$AppDatabase db, $StreakEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StreakEventsCompanion(
                id: id,
                type: type,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StreakEventsCompanion.insert(
                id: id,
                type: type,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StreakEventsTable, StreakEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StreakEventsTable,
                    StreakEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreakEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreakEventsTable,
      StreakEvent,
      $$StreakEventsTableFilterComposer,
      $$StreakEventsTableOrderingComposer,
      $$StreakEventsTableAnnotationComposer,
      $$StreakEventsTableCreateCompanionBuilder,
      $$StreakEventsTableUpdateCompanionBuilder,
      (
        StreakEvent,
        BaseReferences<_$AppDatabase, $StreakEventsTable, StreakEvent>,
      ),
      StreakEvent,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$BlockRulesTableTableManager get blockRules =>
      $$BlockRulesTableTableManager(_db, _db.blockRules);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$UsageSnapshotsTableTableManager get usageSnapshots =>
      $$UsageSnapshotsTableTableManager(_db, _db.usageSnapshots);
  $$ExcusesTableTableManager get excuses =>
      $$ExcusesTableTableManager(_db, _db.excuses);
  $$StreakEventsTableTableManager get streakEvents =>
      $$StreakEventsTableTableManager(_db, _db.streakEvents);
}
