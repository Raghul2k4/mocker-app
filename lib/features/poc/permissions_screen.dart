import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seriously/core/theme/app_theme.dart';
import 'package:seriously/features/poc/poc_providers.dart';

/// Slice 1: every permission is explained BEFORE its request/settings
/// button. Denial is fine — the app stays usable, monitoring just
/// cannot start until all four are granted.
class PermissionsScreen extends ConsumerStatefulWidget {
  const PermissionsScreen({super.key});

  @override
  ConsumerState<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends ConsumerState<PermissionsScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(pocProvider.notifier).refreshPermissions(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Returning from system Settings: re-check what the user granted.
    if (state == AppLifecycleState.resumed) {
      ref.read(pocProvider.notifier).refreshPermissions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final poc = ref.watch(pocProvider);
    final notifier = ref.read(pocProvider.notifier);
    final p = poc.permissions;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Permissions')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Before we start', style: text.headlineLarge),
          const SizedBox(height: 8),
          Text(
            'Seriously? needs four things to spot the app you picked and '
            'show its block screen. Each one is explained below before '
            'you tap anything. Skip one and the app still works — '
            'monitoring just stays off.',
            style: text.bodyLarge,
          ),
          const SizedBox(height: 20),
          _PermissionCard(
            title: 'Usage Access',
            why:
                'So Seriously? can see which app is open and for how '
                'long. This never leaves your phone.',
            granted: p.usageAccess,
            actionLabel: 'Open Usage Access settings',
            onAction: notifier.openUsageAccessSettings,
          ),
          _PermissionCard(
            title: 'Display over other apps',
            why:
                'So the block screen can appear over Instagram/YouTube '
                'when you open the app you told it to block.',
            granted: p.overlay,
            actionLabel: 'Allow display over other apps',
            onAction: notifier.openOverlaySettings,
          ),
          _PermissionCard(
            title: 'Notifications',
            why:
                'Android requires a persistent notification while '
                'monitoring runs, so you can see (and stop) it. '
                'Seriously? sends no other notifications in v1.',
            granted: p.notifications,
            actionLabel: 'Allow notifications',
            onAction: notifier.requestNotifications,
          ),
          _PermissionCard(
            title: 'Battery optimisation',
            why:
                'So your phone does not kill Seriously? in the '
                'background. Some phones (Xiaomi/Samsung/OnePlus) '
                'need this or monitoring silently stops.',
            granted: p.batteryIgnored,
            actionLabel: 'Open battery settings',
            onAction: notifier.openBatteryOptimizationSettings,
          ),
          const SizedBox(height: 20),
          Text(
            'Granted: ${p.grantedCount} / 4',
            style: text.titleLarge?.copyWith(color: AppColors.yellow),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.pop(),
            child: const Text('Done — back to Seriously?'),
          ),
        ],
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({
    required this.title,
    required this.why,
    required this.granted,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String why;
  final bool? granted;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isGranted = granted == true;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  isGranted ? Icons.check_circle : Icons.circle_outlined,
                  color: isGranted ? AppColors.yellow : AppColors.textMuted,
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: text.titleLarge)),
                Text(
                  granted == null ? '…' : (isGranted ? 'GRANTED' : 'NOT YET'),
                  style: text.labelLarge?.copyWith(
                    color: isGranted ? AppColors.yellow : AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(why, style: text.bodyMedium),
            const SizedBox(height: 16),
            if (isGranted)
              OutlinedButton(onPressed: onAction, child: Text(actionLabel))
            else
              ElevatedButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
