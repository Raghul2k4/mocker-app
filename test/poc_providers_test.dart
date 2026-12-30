import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seriously/core/platform/platform_channel_service.dart';
import 'package:seriously/data/db/app_database.dart';
import 'package:seriously/features/home/slice0_providers.dart';
import 'package:seriously/features/poc/poc_providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  var startMonitorCalls = 0;

  setUp(() {
    startMonitorCalls = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(PlatformChannelService.channel, (call) async {
          switch (call.method) {
            case 'hasUsageAccess':
            case 'hasOverlayPermission':
            case 'hasNotificationPermission':
            case 'isIgnoringBatteryOptimizations':
              return false;
            case 'getMonitorStatus':
              return <String, Object?>{'running': false};
            case 'startMonitor':
              startMonitorCalls++;
              return null;
            default:
              return null;
          }
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(PlatformChannelService.channel, null);
  });

  ProviderContainer makeContainer(AppDatabase db) {
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('chooseApp persists a single enabled block rule', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final container = makeContainer(db);
    final notifier = container.read(pocProvider.notifier);

    await notifier.chooseApp(
      const LaunchableApp(
        packageName: 'com.instagram.android',
        label: 'Instagram',
        neverBlock: false,
      ),
    );

    expect(container.read(pocProvider).chosenPackage, 'com.instagram.android');
    final rows = await db.select(db.blockRules).get();
    expect(rows, hasLength(1));
    expect(rows.single.packageName, 'com.instagram.android');
    expect(rows.single.enabled, isTrue);
  });

  test('chooseApp rejects never-block apps', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final container = makeContainer(db);
    final notifier = container.read(pocProvider.notifier);

    await notifier.chooseApp(
      const LaunchableApp(
        packageName: 'com.android.settings',
        label: 'Settings',
        neverBlock: true,
      ),
    );

    expect(container.read(pocProvider).chosenPackage, isNull);
    expect(container.read(pocProvider).message, contains('never-block'));
    expect(await db.select(db.blockRules).get(), isEmpty);
  });

  test('startMonitor is gated on all 4 permissions', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final container = makeContainer(db);
    final notifier = container.read(pocProvider.notifier);

    await notifier.chooseApp(
      const LaunchableApp(
        packageName: 'com.instagram.android',
        label: 'Instagram',
        neverBlock: false,
      ),
    );
    await notifier.refreshPermissions(); // mock: all false
    await notifier.startMonitor();

    expect(startMonitorCalls, 0);
    expect(container.read(pocProvider).monitorRunning, isFalse);
    expect(
      container.read(pocProvider).message,
      contains('Grant all 4 permissions'),
    );
  });
}
