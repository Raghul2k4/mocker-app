import 'package:flutter_test/flutter_test.dart';
import 'package:seriously/core/safety/never_block_list.dart';

void main() {
  group('NeverBlockList (Dart mirror)', () {
    test('critical apps are never blockable', () {
      const neverBlock = [
        'com.android.dialer',
        'com.google.android.dialer',
        'com.android.settings',
        'com.samsung.android.settings',
        'com.google.android.apps.messaging',
        'com.google.android.apps.maps',
        'com.google.android.apps.nbu.paisa.user',
        'com.phonepe.app',
        'com.oplus.settings',
        'com.coloros.dialer',
      ];
      for (final pkg in neverBlock) {
        expect(NeverBlockList.isNeverBlock(pkg), isTrue, reason: pkg);
        expect(NeverBlockList.isBlockable(pkg), isFalse, reason: pkg);
      }
    });

    test('distracting apps remain blockable', () {
      const blockable = [
        'com.instagram.android',
        'com.google.android.youtube',
        'com.netflix.mediaclient',
      ];
      for (final pkg in blockable) {
        expect(NeverBlockList.isNeverBlock(pkg), isFalse, reason: pkg);
      }
    });

    test('empty/blank fails safe to never block', () {
      expect(NeverBlockList.isNeverBlock(''), isTrue);
      expect(NeverBlockList.isNeverBlock('  '), isTrue);
    });

    test('matching is case-insensitive', () {
      expect(NeverBlockList.isNeverBlock('COM.ANDROID.SETTINGS'), isTrue);
    });
  });
}
