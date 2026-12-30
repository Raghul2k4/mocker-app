import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seriously/app.dart';
import 'package:seriously/data/db/app_database.dart';
import 'package:seriously/features/home/slice0_providers.dart';

void main() {
  testWidgets('Slice 1 POC card renders; Slice 0 DB check still works', (
    tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const SeriouslyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SERIOUSLY?'), findsOneWidget);
    expect(find.text('Slice 1 POC — app blocker'), findsOneWidget);
    expect(find.text('Set up permissions'), findsOneWidget);

    // Slice 0 cards now sit below the POC card: scroll them into view.
    await tester.scrollUntilVisible(find.text('Run DB round-trip'), 300);
    await tester.ensureVisible(find.text('Run DB round-trip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Run DB round-trip'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.textContaining('Profiles in DB: 1'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Profiles in DB: 1'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('com.instagram.android'), 300);
    expect(find.text('NEVER BLOCK'), findsWidgets);
  });
}
