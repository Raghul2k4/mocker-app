import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seriously/data/db/app_database.dart';

void main() {
  group('AppDatabase (Slice 0 stub tables)', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async => db.close());

    test('user profile round-trips', () async {
      final id = await db
          .into(db.userProfiles)
          .insert(
            UserProfilesCompanion.insert(
              nickname: const Value('Slice 0 tester'),
              isAdultConfirmed: const Value(true),
              languageCode: const Value('en'),
            ),
          );
      final rows = await db.select(db.userProfiles).get();
      expect(rows.length, 1);
      expect(rows.single.id, id);
      expect(rows.single.nickname, 'Slice 0 tester');
      expect(rows.single.isAdultConfirmed, isTrue);
    });

    test('all stub tables accept a row', () async {
      await db
          .into(db.blockRules)
          .insert(
            BlockRulesCompanion.insert(
              packageName: 'com.instagram.android',
              dailyLimitMinutes: const Value(30),
            ),
          );
      await db.into(db.tasks).insert(TasksCompanion.insert(title: 'Study'));
      await db
          .into(db.usageSnapshots)
          .insert(
            UsageSnapshotsCompanion.insert(
              packageName: 'com.instagram.android',
              usageDate: '2026-12-29',
              usageMinutes: const Value(42),
            ),
          );
      await db
          .into(db.excuses)
          .insert(
            ExcusesCompanion.insert(
              excuseText: 'need OTP',
              verdict: 'good',
              grantedMinutes: const Value(10),
            ),
          );
      await db
          .into(db.streakEvents)
          .insert(StreakEventsCompanion.insert(type: 'kept'));

      expect(await db.select(db.blockRules).get(), hasLength(1));
      expect(await db.select(db.tasks).get(), hasLength(1));
      expect(await db.select(db.usageSnapshots).get(), hasLength(1));
      expect(await db.select(db.excuses).get(), hasLength(1));
      expect(await db.select(db.streakEvents).get(), hasLength(1));
    });
  });
}
