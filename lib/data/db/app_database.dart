import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// Local, offline-first database. One row type per feature; Slice 0 stubs
/// all tables from plan.md so later slices only add behaviour, not schema
/// reshuffles.
class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nickname => text().nullable()();
  BoolColumn get isAdultConfirmed => boolean().nullable()();
  TextColumn get goal => text().nullable()();
  TextColumn get favouriteExcuse => text().nullable()();

  /// 'mild' | 'spicy' (heat level chosen in onboarding, Slice 2/3).
  TextColumn get heatLevel => text().nullable()();

  /// 'en' | 'ta' | 'tanglish' (Slice 2/3).
  TextColumn get languageCode => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class BlockRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get packageName => text()();
  TextColumn get appLabel => text().nullable()();

  /// Null = no daily limit set for this app yet.
  IntColumn get dailyLimitMinutes => integer().nullable()();
  BoolColumn get enabled => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();

  /// Minutes since midnight, null until Slice 5 scheduling is built.
  IntColumn get startMinuteOfDay => integer().nullable()();
  IntColumn get endMinuteOfDay => integer().nullable()();

  /// Bitmask Mon=1 .. Sun=64; 0 = one-off (Slice 5).
  IntColumn get weekdaysMask => integer().withDefault(const Constant(0))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Cache of per-app daily usage (mirrors what UsageStatsManager reports).
/// Written on-device only in Slice 6; usage data never leaves the phone.
class UsageSnapshots extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get packageName => text()();

  /// Local date as yyyy-MM-dd.
  TextColumn get usageDate => text()();
  IntColumn get usageMinutes => integer().withDefault(const Constant(0))();
  DateTimeColumn get capturedAt => dateTime().withDefault(currentDateAndTime)();
}

class Excuses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get packageName => text().nullable()();
  TextColumn get excuseText => text()();

  /// 'good' | 'weak' | 'self-harm' | 'open-anyway' (Slice 8/10).
  TextColumn get verdict => text()();
  IntColumn get grantedMinutes => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class StreakEvents extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 'kept' | 'broken' | 'open-anyway' (Slice 9); free text allowed.
  TextColumn get type => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(
  tables: [
    UserProfiles,
    BlockRules,
    Tasks,
    UsageSnapshots,
    Excuses,
    StreakEvents,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// In-memory database for tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'seriously.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
  }
}
