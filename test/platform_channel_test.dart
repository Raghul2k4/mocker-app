import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seriously/core/platform/platform_channel_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const service = PlatformChannelService();
  MethodCall? lastCall;

  setUp(() {
    lastCall = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(PlatformChannelService.channel, (call) async {
          lastCall = call;
          switch (call.method) {
            case 'ping':
              return 'pong from Kotlin';
            case 'getPlatformInfo':
              return <String, Object?>{
                'platform': 'android',
                'sdkInt': 36,
                'packageName': 'com.techloft.seriously',
                'neverBlockCount': 25,
              };
            case 'getLaunchableApps':
              return <Object?>[
                <String, Object?>{
                  'packageName': 'com.instagram.android',
                  'label': 'Instagram',
                  'neverBlock': false,
                },
                <String, Object?>{
                  'packageName': 'com.android.settings',
                  'label': 'Settings',
                  'neverBlock': true,
                },
              ];
            case 'getMonitorStatus':
              return <String, Object?>{'running': false, 'targetPackage': null};
            default:
              return null;
          }
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(PlatformChannelService.channel, null);
  });

  test('ping returns Kotlin reply', () async {
    expect(await service.ping(), 'pong from Kotlin');
  });

  test('getPlatformInfo parses map', () async {
    final info = await service.getPlatformInfo();
    expect(info['platform'], 'android');
    expect(info['sdkInt'], 36);
    expect(info['packageName'], 'com.techloft.seriously');
  });

  test('getLaunchableApps parses labels and neverBlock flags', () async {
    final apps = await service.getLaunchableApps();
    expect(apps, hasLength(2));
    expect(apps[0].packageName, 'com.instagram.android');
    expect(apps[0].neverBlock, isFalse);
    expect(apps[1].neverBlock, isTrue);
  });

  test('startMonitor sends package, label and roast', () async {
    await service.startMonitor(
      packageName: 'com.instagram.android',
      appLabel: 'Instagram',
      roastMessage: 'roast!',
    );
    expect(lastCall?.method, 'startMonitor');
    expect(lastCall?.arguments['packageName'], 'com.instagram.android');
    expect(lastCall?.arguments['appLabel'], 'Instagram');
    expect(lastCall?.arguments['roastMessage'], 'roast!');
  });
}
