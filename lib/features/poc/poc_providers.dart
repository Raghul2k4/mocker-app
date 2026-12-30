import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seriously/core/platform/platform_channel_service.dart';
import 'package:seriously/data/db/app_database.dart';
import 'package:seriously/features/home/slice0_providers.dart';

/// Permission snapshot for the Slice 1 POC gate.
class PocPermissions {
  const PocPermissions({
    this.usageAccess,
    this.overlay,
    this.notifications,
    this.batteryIgnored,
  });

  /// Null = not checked yet (or channel unavailable).
  final bool? usageAccess;
  final bool? overlay;
  final bool? notifications;
  final bool? batteryIgnored;

  int get grantedCount => [
    usageAccess,
    overlay,
    notifications,
    batteryIgnored,
  ].where((v) => v == true).length;

  bool get allGranted => grantedCount == 4;

  PocPermissions copyWith({
    bool? usageAccess,
    bool? overlay,
    bool? notifications,
    bool? batteryIgnored,
  }) {
    return PocPermissions(
      usageAccess: usageAccess ?? this.usageAccess,
      overlay: overlay ?? this.overlay,
      notifications: notifications ?? this.notifications,
      batteryIgnored: batteryIgnored ?? this.batteryIgnored,
    );
  }
}

class PocState {
  const PocState({
    this.permissions = const PocPermissions(),
    this.chosenPackage,
    this.chosenLabel,
    this.apps = const [],
    this.appsLoading = false,
    this.monitorRunning = false,
    this.message,
  });

  final PocPermissions permissions;
  final String? chosenPackage;
  final String? chosenLabel;
  final List<LaunchableApp> apps;
  final bool appsLoading;
  final bool monitorRunning;
  final String? message;

  bool get canStartMonitor =>
      permissions.allGranted && chosenPackage != null && !monitorRunning;

  PocState copyWith({
    PocPermissions? permissions,
    String? chosenPackage,
    String? chosenLabel,
    List<LaunchableApp>? apps,
    bool? appsLoading,
    bool? monitorRunning,
    String? message,
    bool clearMessage = false,
  }) {
    return PocState(
      permissions: permissions ?? this.permissions,
      chosenPackage: chosenPackage ?? this.chosenPackage,
      chosenLabel: chosenLabel ?? this.chosenLabel,
      apps: apps ?? this.apps,
      appsLoading: appsLoading ?? this.appsLoading,
      monitorRunning: monitorRunning ?? this.monitorRunning,
      message: clearMessage ? null : (message ?? this.message),
    );
  }
}

/// Slice 1 POC state: permissions, single chosen app (persisted in
/// BlockRules), monitor on/off. All channel/DB failures are non-fatal:
/// the app stays usable with the feature simply unavailable.
class PocNotifier extends Notifier<PocState> {
  @override
  PocState build() => const PocState();

  PlatformChannelService get _channel => ref.read(platformChannelProvider);
  AppDatabase get _db => ref.read(databaseProvider);

  Future<void> loadInitial() async {
    await loadChosenApp();
    await refreshPermissions();
    await refreshMonitorStatus();
  }

  Future<void> loadChosenApp() async {
    try {
      final rows = await (_db.select(
        _db.blockRules,
      )..where((t) => t.enabled.equals(true))).get();
      if (rows.isNotEmpty) {
        state = state.copyWith(
          chosenPackage: rows.first.packageName,
          chosenLabel: rows.first.appLabel,
        );
      }
    } catch (e) {
      state = state.copyWith(message: 'Could not read chosen app: $e');
    }
  }

  Future<void> refreshPermissions() async {
    try {
      final p = PocPermissions(
        usageAccess: await _channel.hasUsageAccess(),
        overlay: await _channel.hasOverlayPermission(),
        notifications: await _channel.hasNotificationPermission(),
        batteryIgnored: await _channel.isIgnoringBatteryOptimizations(),
      );
      state = state.copyWith(permissions: p);
    } catch (_) {
      // Channel unavailable (widget tests, non-Android): leave as unknown.
    }
  }

  Future<void> refreshMonitorStatus() async {
    try {
      final status = await _channel.getMonitorStatus();
      state = state.copyWith(monitorRunning: status['running'] == true);
    } catch (_) {
      // Leave previous value.
    }
  }

  Future<void> loadApps() async {
    state = state.copyWith(appsLoading: true, clearMessage: true);
    try {
      final apps = await _channel.getLaunchableApps();
      state = state.copyWith(apps: apps, appsLoading: false);
    } catch (e) {
      state = state.copyWith(
        appsLoading: false,
        message: 'Could not list apps: $e',
      );
    }
  }

  /// Persist [app] as the single POC block target. Never-block apps are
  /// rejected here as well as in the picker UI and the Kotlin service.
  Future<void> chooseApp(LaunchableApp app) async {
    if (app.neverBlock) {
      state = state.copyWith(
        message: '${app.label} is a never-block app. Seriously? refuses.',
      );
      return;
    }
    try {
      await _db.transaction(() async {
        await _db.delete(_db.blockRules).go();
        await _db
            .into(_db.blockRules)
            .insert(
              BlockRulesCompanion.insert(
                packageName: app.packageName,
                appLabel: Value(app.label),
                enabled: const Value(true),
              ),
            );
      });
      state = state.copyWith(
        chosenPackage: app.packageName,
        chosenLabel: app.label,
        message: 'Blocking target set to ${app.label}.',
      );
    } catch (e) {
      state = state.copyWith(message: 'Could not save chosen app: $e');
    }
  }

  Future<void> requestNotifications() async {
    try {
      await _channel.requestNotificationPermission();
    } catch (_) {}
    await refreshPermissions();
  }

  Future<void> openUsageAccessSettings() async {
    try {
      await _channel.openUsageAccessSettings();
    } catch (_) {}
  }

  Future<void> openOverlaySettings() async {
    try {
      await _channel.openOverlaySettings();
    } catch (_) {}
  }

  Future<void> openBatteryOptimizationSettings() async {
    try {
      await _channel.openBatteryOptimizationSettings();
    } catch (_) {}
  }

  static String roastFor(String label) =>
      'Seriously? You literally picked $label to block. '
      'Future-you says thanks. Past-you: go do the thing you promised.';

  Future<void> startMonitor() async {
    final pkg = state.chosenPackage;
    if (pkg == null) {
      state = state.copyWith(message: 'Choose an app to block first.');
      return;
    }
    if (!state.permissions.allGranted) {
      state = state.copyWith(
        message: 'Grant all 4 permissions first (Permissions screen).',
      );
      return;
    }
    try {
      await _channel.startMonitor(
        packageName: pkg,
        appLabel: state.chosenLabel ?? pkg,
        roastMessage: roastFor(state.chosenLabel ?? pkg),
      );
      state = state.copyWith(
        monitorRunning: true,
        message: 'Monitoring on. Open ${state.chosenLabel ?? pkg} and enjoy.',
      );
    } catch (e) {
      state = state.copyWith(message: 'Could not start monitoring: $e');
    }
  }

  Future<void> stopMonitor() async {
    try {
      await _channel.stopMonitor();
      state = state.copyWith(monitorRunning: false, message: 'Monitoring off.');
    } catch (e) {
      state = state.copyWith(message: 'Could not stop monitoring: $e');
    }
  }
}

final pocProvider = NotifierProvider<PocNotifier, PocState>(PocNotifier.new);
