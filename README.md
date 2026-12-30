# Seriously?

Android app combining a scheduler, screen-time monitor and app blocker,
with a coach that playfully roasts the user.

Flutter UI · Riverpod · Drift (local SQLite, offline-first) · Kotlin
platform channels. No Accessibility API in v1. Usage data never leaves
the phone.

Build plan and slice gates: see [`plan.md`](plan.md).

## Slice 0 — Foundation (current)

- Flutter scaffold (Android-only, `com.techloft.seriously`), dark theme:
  bold yellow on deep indigo, chunky type, 64dp-minimum buttons.
- Riverpod providers + `go_router` (single home route for now).
- Drift database (`lib/data/db/app_database.dart`) with stub tables:
  `UserProfiles`, `BlockRules`, `Tasks`, `UsageSnapshots`, `Excuses`,
  `StreakEvents`.
- Kotlin `MethodChannel` skeleton (`com.techloft.seriously/platform`):
  `ping` and `getPlatformInfo` from `MainActivity`.
- Never-block safety guardrail in Dart **and** Kotlin
  (`NeverBlockList`): phone/dialer, SMS, emergency, maps, payment/UPI
  and Settings apps can never be blocked. Fail-safe: unknown/empty
  packages are also never blocked.
- Home screen demos: DB round-trip, Kotlin ping, guardrail rows.

Out of scope for Slice 0 (per plan): real app detection/blocking,
permissions, onboarding, roasts, scheduler UI. Slice 0 gate: **OK by user**.

## Slice 1 — POC: detect one app, show block screen (current)

- `PermissionsScreen`: explains Usage Access, "Display over other
  apps", Notifications and Battery optimisation *before* each
  request/settings button; denial just keeps monitoring off.
- `AppPickerScreen`: launchable apps from `PackageManager`, search,
  pick exactly one (persisted in `BlockRules`). Never-block apps
  (phone/SMS/emergency/maps/payment/Settings) are locked.
- Kotlin `MonitorService` foreground service (`specialUse` type):
  polls `UsageStatsManager`, shows a native full-screen overlay
  (static roast + "Back to work" → HOME) when the chosen app opens.
  No Accessibility API.
- Start/stop from the home POC card; Start unlocks at 4/4 permissions
  + one chosen app. Debug APK: `build/app/outputs/flutter-apk/app-debug.apk`.

### User real-phone test (Slice 1 gate)

1. Install/run on a real phone (`flutter run` or the APK above).
2. **Set up permissions** → grant all 4.
3. **Choose app to block** → pick one (e.g. Instagram).
4. **Start monitoring** → "Seriously? is watching" notification shows.
5. Open the chosen app → block screen within ~1s.
6. **Back to work** → home screen; re-open → blocked again.
7. Open a different app → nothing happens.
8. **Stop monitoring** → notification gone; app opens freely.

Report phone model + Android version + any failing step (with
`adb logcat` around step 5 if it fails). Slice 2 starts only after OK.

## Run / verify

```powershell
flutter pub get
flutter analyze        # expected: No issues found
flutter test           # Dart unit/widget tests (in-memory DB)
flutter build apk --debug
# Kotlin unit tests:
.\android\gradlew.bat -p android testDebugUnitTest --tests "com.techloft.seriously.NeverBlockListTest"
```

Install the debug APK (`build/app/outputs/flutter-apk/app-debug.apk`) on
a real phone with `flutter run` and follow the Slice 1 test above.
(Slice 0's **Run DB round-trip** / **Ping Kotlin** cards are still on
the home screen below the POC card.)

Next slice (Slice 2: warning screen + lite onboarding) starts only
after OK on the Slice 1 real-phone test.
