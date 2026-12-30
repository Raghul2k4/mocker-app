import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seriously/core/platform/platform_channel_service.dart';
import 'package:seriously/core/theme/app_theme.dart';
import 'package:seriously/features/poc/poc_providers.dart';

/// Slice 1 picker: exactly one block target. Never-block apps are
/// listed (so the guardrail is visible) but cannot be selected.
class AppPickerScreen extends ConsumerStatefulWidget {
  const AppPickerScreen({super.key});

  @override
  ConsumerState<AppPickerScreen> createState() => _AppPickerScreenState();
}

class _AppPickerScreenState extends ConsumerState<AppPickerScreen> {
  String _query = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(pocProvider.notifier).loadApps(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final poc = ref.watch(pocProvider);
    final text = Theme.of(context).textTheme;
    final visible = poc.apps
        .where(
          (a) =>
              a.label.toLowerCase().contains(_query.toLowerCase()) ||
              a.packageName.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Choose app to block')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'Pick ONE app for the Slice 1 test. Phone, SMS, emergency, '
              'maps, payment and Settings apps are locked — Seriously? '
              'will never block those.',
              style: text.bodyMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search apps…',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          if (poc.message != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                poc.message!,
                style: text.bodyMedium?.copyWith(color: AppColors.yellow),
              ),
            ),
          Expanded(
            child: poc.appsLoading
                ? const Center(child: CircularProgressIndicator())
                : poc.apps.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'No apps loaded yet.\nTap retry below.',
                        style: text.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: visible.length,
                    itemBuilder: (context, i) =>
                        _AppRow(app: visible[i], chosen: poc.chosenPackage),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: OutlinedButton(
              onPressed: poc.appsLoading
                  ? null
                  : () => ref.read(pocProvider.notifier).loadApps(),
              child: const Text('Retry / reload apps'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppRow extends ConsumerWidget {
  const _AppRow({required this.app, required this.chosen});

  final LaunchableApp app;
  final String? chosen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final isChosen = chosen == app.packageName;
    final enabled = !app.neverBlock;
    return ListTile(
      enabled: enabled,
      leading: Icon(
        app.neverBlock
            ? Icons.lock
            : (isChosen ? Icons.check_circle : Icons.apps),
        color: app.neverBlock || isChosen
            ? AppColors.yellow
            : AppColors.textMuted,
      ),
      title: Text(app.label, style: text.bodyLarge),
      subtitle: Text(app.packageName, style: text.bodyMedium),
      trailing: app.neverBlock
          ? Text(
              'NEVER BLOCK',
              style: text.labelLarge?.copyWith(
                color: AppColors.yellow,
                fontSize: 12,
              ),
            )
          : null,
      selected: isChosen,
      onTap: !enabled
          ? null
          : () async {
              await ref.read(pocProvider.notifier).chooseApp(app);
              if (context.mounted) context.pop();
            },
    );
  }
}
