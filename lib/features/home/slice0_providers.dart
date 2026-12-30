import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seriously/core/platform/platform_channel_service.dart';
import 'package:seriously/data/db/app_database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final platformChannelProvider = Provider<PlatformChannelService>(
  (ref) => const PlatformChannelService(),
);

/// Demo state for the Slice 0 debug-ish home sections.
class Slice0DemoState {
  const Slice0DemoState({this.dbResult, this.channelResult, this.busy = false});

  final String? dbResult;
  final String? channelResult;
  final bool busy;

  Slice0DemoState copyWith({
    String? dbResult,
    String? channelResult,
    bool? busy,
  }) {
    return Slice0DemoState(
      dbResult: dbResult ?? this.dbResult,
      channelResult: channelResult ?? this.channelResult,
      busy: busy ?? this.busy,
    );
  }
}

class Slice0DemoNotifier extends Notifier<Slice0DemoState> {
  @override
  Slice0DemoState build() => const Slice0DemoState();

  /// Slice 0 exit check: insert a profile, read it back from Drift.
  Future<void> runDatabaseRoundTrip() async {
    state = state.copyWith(busy: true);
    try {
      final db = ref.read(databaseProvider);
      final id = await db
          .into(db.userProfiles)
          .insert(
            UserProfilesCompanion.insert(
              nickname: const Value('Slice 0 tester'),
              languageCode: const Value('en'),
            ),
          );
      final profiles = await db.select(db.userProfiles).get();
      final latest = profiles.isEmpty ? 'none' : profiles.last.nickname;
      state = state.copyWith(
        busy: false,
        dbResult:
            'Inserted profile #$id. Profiles in DB: ${profiles.length} '
            '(latest: $latest)',
      );
    } catch (e) {
      state = state.copyWith(busy: false, dbResult: 'DB round-trip failed: $e');
    }
  }

  Future<void> runChannelPing() async {
    state = state.copyWith(busy: true);
    try {
      final service = ref.read(platformChannelProvider);
      final pong = await service.ping();
      final info = await service.getPlatformInfo();
      state = state.copyWith(
        busy: false,
        channelResult:
            '$pong | sdk=${info['sdkInt']} pkg=${info['packageName']}',
      );
    } catch (e) {
      state = state.copyWith(busy: false, channelResult: 'Channel failed: $e');
    }
  }
}

final slice0DemoProvider =
    NotifierProvider<Slice0DemoNotifier, Slice0DemoState>(
      Slice0DemoNotifier.new,
    );
