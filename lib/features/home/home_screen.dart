import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seriously/core/safety/never_block_list.dart';
import 'package:seriously/core/theme/app_theme.dart';
import 'package:seriously/features/home/slice0_providers.dart';
import 'package:seriously/features/poc/poc_providers.dart';

/// Slice 0 shell + Slice 1 POC card (permissions, one chosen app,
/// monitor toggle). Slice 0 check cards remain below as proof.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(pocProvider.notifier).loadInitial(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final notifier = ref.read(pocProvider.notifier);
      notifier.refreshPermissions();
      notifier.refreshMonitorStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final demo = ref.watch(slice0DemoProvider);
    final demoNotifier = ref.read(slice0DemoProvider.notifier);
    final poc = ref.watch(pocProvider);
    final pocNotifier = ref.read(pocProvider.notifier);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'SERIOUSLY?',
              style: text.displayLarge?.copyWith(color: AppColors.yellow),
            ),
            const SizedBox(height: 8),
            Text(
              'Slice 1 POC: pick one app, open it, get blocked. '
              'That is the whole test. Everything else comes later, '
              'one OK at a time.',
              style: text.bodyLarge,
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Slice 1 POC — app blocker', style: text.titleLarge),
                    const SizedBox(height: 12),
                    _StatusLine(
                      label: 'Permissions',
                      value: '${poc.permissions.grantedCount} / 4 granted',
                      ok: poc.permissions.allGranted,
                    ),
                    _StatusLine(
                      label: 'App to block',
                      value: poc.chosenLabel ?? 'Not chosen yet',
                      ok: poc.chosenPackage != null,
                    ),
                    _StatusLine(
                      label: 'Monitoring',
                      value: poc.monitorRunning ? 'ON' : 'OFF',
                      ok: poc.monitorRunning,
                    ),
                    if (poc.message != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        poc.message!,
                        style: text.bodyMedium?.copyWith(
                          color: AppColors.yellow,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.push('/permissions'),
                      child: const Text('Set up permissions'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => context.push('/apps'),
                      child: Text(
                        poc.chosenLabel == null
                            ? 'Choose app to block'
                            : 'Change app (${poc.chosenLabel})',
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (poc.monitorRunning)
                      OutlinedButton(
                        onPressed: pocNotifier.stopMonitor,
                        child: const Text('Stop monitoring'),
                      )
                    else
                      ElevatedButton(
                        onPressed: poc.canStartMonitor
                            ? pocNotifier.startMonitor
                            : null,
                        child: const Text('Start monitoring'),
                      ),
                    if (!poc.monitorRunning && !poc.canStartMonitor) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Start unlocks after all 4 permissions are '
                        'granted and one app is chosen.',
                        style: text.bodyMedium,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Slice 0 checks (still here on purpose)',
              style: text.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Theme, local DB, Kotlin channel, and the never-block '
              'guardrail from the foundation slice.',
              style: text.bodyMedium,
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Local database (Drift)',
              body:
                  'Insert a profile and read it back. '
                  'Offline-first: nothing leaves this phone.',
              buttonLabel: 'Run DB round-trip',
              onPressed: demo.busy ? null : demoNotifier.runDatabaseRoundTrip,
              result: demo.dbResult,
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Android platform channel',
              body: 'Ping the Kotlin side via MethodChannel.',
              buttonLabel: 'Ping Kotlin',
              onPressed: demo.busy ? null : demoNotifier.runChannelPing,
              result: demo.channelResult,
              outlined: true,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Never-block guardrail', style: text.titleLarge),
                    const SizedBox(height: 8),
                    Text(
                      'These must never be blocked (Slice 10 audits further):',
                      style: text.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    _GuardrailRow(
                      packageName: 'com.android.settings',
                      neverBlock: NeverBlockList.isNeverBlock(
                        'com.android.settings',
                      ),
                    ),
                    _GuardrailRow(
                      packageName: 'com.google.android.dialer',
                      neverBlock: NeverBlockList.isNeverBlock(
                        'com.google.android.dialer',
                      ),
                    ),
                    _GuardrailRow(
                      packageName: 'com.instagram.android',
                      neverBlock: NeverBlockList.isNeverBlock(
                        'com.instagram.android',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusLine extends StatelessWidget {
  const _StatusLine({
    required this.label,
    required this.value,
    required this.ok,
  });

  final String label;
  final String value;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            ok ? Icons.check_circle : Icons.circle_outlined,
            size: 20,
            color: ok ? AppColors.yellow : AppColors.textMuted,
          ),
          const SizedBox(width: 10),
          Text('$label: ', style: text.bodyLarge),
          Expanded(
            child: Text(
              value,
              style: text.bodyLarge?.copyWith(
                color: ok ? AppColors.yellow : AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.body,
    required this.buttonLabel,
    required this.onPressed,
    required this.result,
    this.outlined = false,
  });

  final String title;
  final String body;
  final String buttonLabel;
  final VoidCallback? onPressed;
  final String? result;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: text.titleLarge),
            const SizedBox(height: 8),
            Text(body, style: text.bodyMedium),
            const SizedBox(height: 16),
            if (outlined)
              OutlinedButton(onPressed: onPressed, child: Text(buttonLabel))
            else
              ElevatedButton(onPressed: onPressed, child: Text(buttonLabel)),
            if (result != null) ...[
              const SizedBox(height: 12),
              Text(
                result!,
                style: text.bodyLarge?.copyWith(color: AppColors.yellow),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _GuardrailRow extends StatelessWidget {
  const _GuardrailRow({required this.packageName, required this.neverBlock});

  final String packageName;
  final bool neverBlock;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            neverBlock ? Icons.lock : Icons.lock_open,
            color: neverBlock ? AppColors.yellow : AppColors.textMuted,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(packageName, style: text.bodyMedium)),
          Text(
            neverBlock ? 'NEVER BLOCK' : 'blockable',
            style: text.labelLarge?.copyWith(
              color: neverBlock ? AppColors.yellow : AppColors.textMuted,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
