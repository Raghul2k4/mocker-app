import 'package:flutter/services.dart';

/// A launchable app reported by the Kotlin side (Slice 1 app picker).
class LaunchableApp {
  const LaunchableApp({
    required this.packageName,
    required this.label,
    required this.neverBlock,
  });

  factory LaunchableApp.fromMap(Map<dynamic, dynamic> map) {
    return LaunchableApp(
      packageName: '${map['packageName'] ?? ''}',
      label: '${map['label'] ?? map['packageName'] ?? ''}',
      neverBlock: map['neverBlock'] == true,
    );
  }

  final String packageName;
  final String label;

  /// True for phone/SMS/emergency/maps/payment/Settings apps: shown in
  /// the picker but never selectable, never blocked.
  final bool neverBlock;
}

/// Flutter <-> Kotlin bridge.
///
/// Slice 0: ping / getPlatformInfo. Slice 1 adds permission state,
/// launchable-app listing, and foreground-monitor control.
/// Usage stats themselves are never sent anywhere off-device.
class PlatformChannelService {
  const PlatformChannelService();

  static const MethodChannel _channel = MethodChannel(
    'com.techloft.seriously/platform',
  );

  /// Exposed for tests that mock the channel.
  static const MethodChannel channel = _channel;

  Future<String> ping() async {
    final result = await _channel.invokeMethod<String>('ping');
    return result ?? 'no-response';
  }

  Future<Map<String, Object?>> getPlatformInfo() async {
    final result = await _channel.invokeMethod<Map<dynamic, dynamic>>(
      'getPlatformInfo',
    );
    if (result == null) return const {};
    return result.map((key, value) => MapEntry('$key', value as Object?));
  }

  // --- Permissions (explain in UI before calling the open/request ones) ---

  Future<bool> hasUsageAccess() async =>
      await _channel.invokeMethod<bool>('hasUsageAccess') ?? false;

  Future<void> openUsageAccessSettings() =>
      _channel.invokeMethod<void>('openUsageAccessSettings');

  Future<bool> hasOverlayPermission() async =>
      await _channel.invokeMethod<bool>('hasOverlayPermission') ?? false;

  Future<void> openOverlaySettings() =>
      _channel.invokeMethod<void>('openOverlaySettings');

  Future<bool> hasNotificationPermission() async =>
      await _channel.invokeMethod<bool>('hasNotificationPermission') ?? false;

  /// Triggers the Android 13+ runtime prompt; resolves with granted?
  Future<bool> requestNotificationPermission() async =>
      await _channel.invokeMethod<bool>('requestNotificationPermission') ??
      false;

  Future<bool> isIgnoringBatteryOptimizations() async =>
      await _channel.invokeMethod<bool>('isIgnoringBatteryOptimizations') ??
      false;

  Future<void> openBatteryOptimizationSettings() =>
      _channel.invokeMethod<void>('openBatteryOptimizationSettings');

  // --- App picker + monitor ---

  Future<List<LaunchableApp>> getLaunchableApps() async {
    final result = await _channel.invokeMethod<List<dynamic>>(
      'getLaunchableApps',
    );
    if (result == null) return const [];
    return result
        .whereType<Map<dynamic, dynamic>>()
        .map(LaunchableApp.fromMap)
        .toList();
  }

  Future<void> startMonitor({
    required String packageName,
    required String appLabel,
    required String roastMessage,
  }) {
    return _channel.invokeMethod<void>('startMonitor', {
      'packageName': packageName,
      'appLabel': appLabel,
      'roastMessage': roastMessage,
    });
  }

  Future<void> stopMonitor() => _channel.invokeMethod<void>('stopMonitor');

  Future<Map<String, Object?>> getMonitorStatus() async {
    final result = await _channel.invokeMethod<Map<dynamic, dynamic>>(
      'getMonitorStatus',
    );
    if (result == null) return const {};
    return result.map((key, value) => MapEntry('$key', value as Object?));
  }
}
