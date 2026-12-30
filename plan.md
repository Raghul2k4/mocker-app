# Seriously? — Slice-Based Build Plan

> Android app: scheduler + screen-time monitor + app blocker, with a coach that playfully roasts the user.
> Flutter UI · Riverpod · local DB (Drift/SQLite, offline-first) · Kotlin platform channels (no Accessibility API in v1)

**Working rule (from brief):** Build Slice 1 (proof of concept) first, demo it on a real phone, wait for OK. Then one slice at a time — each slice ends with a demo + explicit OK gate before the next slice starts. No big-bang rewrites.

---

## 1. Ground rules for every slice

| Rule | Detail |
|---|---|
| Offline-first | All data stays on device. Usage data never leaves the phone. No backend, no accounts in v1. |
| Safety (non-negotiable, stubbed in Slice 1, hardened in Slice 10) | Never block: phone/dialer, SMS, emergency, maps, payment/UPI apps, Settings. Roast habits only, never identity/health/appearance. Mild mode + "Not today" always available (disables roasting/blocking for the day). Self-harm mention in an excuse → stop roasting, unblock, show Tele-MANAS **14416**. |
| Permissions | Explain *why* in-product before the system prompt. Handle denial gracefully (feature disabled, app still usable). Handle battery-optimisation exemption flow. |
| Language | English / Tamil / Tanglish (Tamil written in Latin script) from Slice 3 onward; string resources only, no hard-coded UI text. |
| Design | Bold yellow + deep indigo, chunky type, big buttons, dark mode. Established in Slice 0, reused everywhere. |

### Permission matrix

| Permission | Used for | Explained as |
|---|---|---|
| Usage Access (`PACKAGE_USAGE_STATS`) | Screen time + foreground-app detection | "So Seriously? can see which app is open and for how long — this never leaves your phone." |
| Display over other apps (`SYSTEM_ALERT_WINDOW`) | Full-screen block overlay | "So the block screen can appear over Instagram/YouTube when your time is up." |
| Foreground service | Always-on detection while monitoring is on | Persistent notification: "Seriously? is watching for distractions." |
| Notifications (Android 13+) | Foreground-service notification | Required by Android; cannot run the service without it. |
| Battery optimisation exemption | Keep the service alive (OEM killers) | "So your phone doesn't kill Seriously? in the background." |

> ⚠️ Play Store note (Slice 11): Usage Access + overlay + `specialUse` foreground service all need policy declarations/justification. Plan for that before submission, not after.

### Architecture at a glance

```
Flutter (UI, Riverpod, Drift DB)
  ├─ MethodChannel  → UsageStatsManager (today/weekly per-app usage)
  ├─ MethodChannel  → Foreground service control (start/stop, chosen apps, limits)
  └─ EventChannel   ← foreground-app changes, usage ticks
Kotlin foreground service
  ├─ Polls UsageStatsManager events (~1s) for ACTIVITY_RESUMED
  ├─ Checks: is app blocklisted? during task? over daily limit? in temporary allowance?
  └─ Shows native overlay (WindowManager, TYPE_APPLICATION_OVERLAY) → roast + actions
        ├─ "Back to work"      → HOME intent
        ├─ "Ask excuse"        → Flutter excuse sheet (judged per Slice 8 rules)
        └─ "Open anyway"        → after 10s countdown, breaks streak
```

Native overlay (not a Flutter activity launched from background) is the reliable route on Android 10+ background-activity-start restrictions. Confirm this in Slice 1.

---

## 2. Slice map

| # | Slice | Demo on a real phone proves… | Gate |
|---|---|---|---|
| 0 | Foundation: scaffold, theme, DB, never-block stub | App launches, dark indigo/yellow theme, empty DB round-trips | OK |
| **1** | **POC: detect 1 chosen app → block screen** | **Chosen app opens → roast overlay appears → Back to work exits. THE critical risk, retired first.** | **OK required** |
| 2 | Warning screen + lite onboarding | First-run flow persists nickname/age/language/heat/excuse | OK |
| 3 | Roast engine v1 (rules + 3 languages + mild mode) | Same trigger, different roast by language/heat; "Not today" silences it | OK |
| 4 | Blocklist + daily limits (multi-app) | Pick 3 apps, set limits; limit hit → blocked | OK |
| 5 | Scheduler (tasks, repeat, Done/Skip/Real reason) | Create recurring task, mark done/skipped with reason | OK |
| 6 | Screen-time dashboard (today + weekly) | Chart matches Android Digital Wellbeing numbers | OK |
| 7 | Blocking v2: task-window + limit logic in service | App blocked only during task / after limit, not otherwise | OK |
| 8 | Ask Excuse v1 (rule-based judge) | Good excuse → 5/10/15 min pass; weak → roast + 1 retry; 10s "open anyway" | OK |
| 9 | Streaks + Hall of Excuses | Broken streaks recorded; weekly excuse list renders | OK |
| 10 | Safety hardening | Self-harm text → Tele-MANAS screen, unblocked; never-block list provably enforced | OK |
| 11 | Polish + Play Store readiness | Battery-killer survival test, permission-denial paths, store declarations | Ship decision |

Post-v1 (not in this plan): AI excuse judge replacing Slice 8 rules.

---

## 3. Slice details

### Slice 0 — Foundation
- **Build:** Flutter project; Riverpod; Drift DB (tables stubbed: `UserProfile`, `BlockRule`, `Task`, `UsageSnapshot`, `Excuse`, `StreakEvent`); `go_router` or Navigator 2.0; theme (yellow `#FFD60A`-ish on deep indigo, chunky display font, dark-only); Kotlin side: empty `MainActivity` + method channel skeleton; `NeverBlockList` (phone, SMS, emergency, maps, payment, Settings by package/category) as a single Kotlin object + Dart mirror, unit-tested, enforced from day one.
- **Demo:** Cold launch renders themed shell; DB insert/read shown in a debug screen.
- **Out of scope:** Any real blocking, any real usage data.
- **Exit criteria:** `flutter analyze` clean; theme matches design tokens; never-block unit tests pass.

### Slice 1 — POC: detect one app, show block screen ⭐
- **Build:**
  - Permission explainer screens (usage access, overlay, notifications, battery) → system prompts; denial → disabled state with retry.
  - App picker: list launchable apps (`PackageManager`), pick **exactly one**.
  - Kotlin foreground service (`specialUse` type): polls `UsageStatsManager` events; on chosen app resumed → native overlay window with static roast text + "Back to work" (HOME intent).
  - Start/stop toggle in Flutter via method channel.
- **Demo (real phone):** Enable monitoring → open chosen app → overlay appears within ~1s → "Back to work" lands on home screen. Repeat 5×. Try a *non*-chosen app → nothing happens.
- **Out of scope:** Roast variety, limits, excuses, "open anyway".
- **Exit criteria:** Works on a physical device (note Android version + OEM), overlay doesn't leak on app switch, service survives screen-off. **Stop here and wait for OK.**

### Slice 2 — Warning screen + lite onboarding
- **Build:** Warning screen — *"This app remembers every promise you make. And every single one you break."* → "Yeah, I can do this 😤" / "I'll go to mommy 🥺" (second joke screen with a way back + exit). Then onboarding: nickname, **18+ confirm gate**, goal, favourite excuse, heat level, language (EN/Tamil/Tanglish). Persist `UserProfile` in Drift.
- **Demo:** Fresh install → full first-run flow → values survive app restart.
- **Out of scope:** Apps-to-block & daily limits step (Slice 4), roast content (Slice 3).
- **Exit criteria:** Under-18 path exits gracefully; language choice is stored and switchable in settings later.

### Slice 3 — Roast engine v1
- **Build:** Local roast templates (JSON/assets) keyed by trigger (limit hit, task time, weak excuse) × heat level (mild/spicy) × language (EN / Tamil script / Tanglish). No AI. `RoastService` in Dart picks template, avoids immediate repeats, interpolates nickname/goal/favourite excuse. "Not today" toggle pauses roasting + blocking until midnight. Wire into Slice 1 overlay (overlay shows roast text sent from Flutter/service config).
- **Demo:** Trigger block in each language/heat combo; "Not today" → app opens freely.
- **Exit criteria:** No template roasts identity/health/appearance; all strings reviewed; unit tests for picker.

### Slice 4 — Blocklist + daily limits (multi-app)
- **Build:** Multi-select app picker (replaces Slice 1 single pick); per-app daily limit (minutes); `BlockRule` table; limits pushed to Kotlin service config; **never-block enforcement in the picker UI and in the service** (defence in depth). Reuse onboarding step here: "apps to block + daily limits" added to first-run flow.
- **Demo:** Blocklist of 3 apps with different limits; exceed the shortest → blocked; others still open.
- **Exit criteria:** Settings/dialer/maps can never be selected; service re-reads config without restart.

### Slice 5 — Scheduler
- **Build:** Tasks CRUD: title, time, repeat (daily/weekdays/custom days), start/end. States: upcoming → Done / Skip / "Real reason" (free text, stored). Local notifications for task start (explain permission). Drift `Task` + `TaskLog`.
- **Demo:** Create repeating task → appears on schedule → log Done, Skip+reason, record real reason.
- **Out of scope:** Blocking during task (Slice 7) — scheduler is fully usable standalone first.
- **Exit criteria:** Repeat logic unit-tested (incl. midnight/week boundaries); notifications fire on device.

### Slice 6 — Screen-time dashboard
- **Build:** Method channel → `UsageStatsManager.queryUsageStats` aggregated per app for today + last 7 days; Flutter charts (today list + weekly bars); compare against blocklist limits; cache snapshots in Drift. Verify totals ≈ Digital Wellbeing.
- **Demo:** Dashboard numbers match Digital Wellbeing within a minute.
- **Exit criteria:** Empty-day/no-permission states handled; no data leaves device (no network calls at all in app yet).

### Slice 7 — Blocking v2 (real rules in the service)
- **Build:** Service now blocks when **(a)** chosen app opened during an active task window, **or (b)** daily limit exceeded. Overlay gains: roast (Slice 3), "Back to work", "Ask excuse" button (opens Flutter excuse sheet — full flow in Slice 8), but no grant logic yet. Temporary-allowance table stubbed.
- **Demo:** Outside task + under limit → app opens fine. Start a task → same app now blocked. End task → free again.
- **Exit criteria:** Rule matrix (task × limit × allowance) covered by Kotlin unit tests; no false blocks after task ends.

### Slice 8 — Ask Excuse v1 (rule-based judge)
- **Build:**
  - Excuse input sheet (from overlay). **Safety check first:** self-harm keywords → immediate unblock + Tele-MANAS 14416 screen (full hardening Slice 10, basic guard here).
  - Rule judge: good-reason keywords/intent patterns (work, family emergency, OTP, maps-like needs…) → grant **5 / 10 / 15 min** pass (user picks), allowance expiry re-blocks via service.
  - Weak reason → roast reply (e.g. *"'Just checking' was also yesterday's excuse."*) + **one retry**.
  - After 10-second countdown (always visible): "Open anyway (breaks streak)" → immediate open, streak event logged.
  - Every excuse saved locally (`Excuse` table: text, verdict, grant, timestamp).
- **Demo:** "Need OTP for bank login" → 10-min pass → re-blocked at expiry. "Just checking" → roasted → retry → still weak → countdown path works.
- **Exit criteria:** Allowance expiry precise (±30s); retry limited to once; 10s timer cannot be skipped by back button.

### Slice 9 — Streaks, promises & Hall of Excuses
- **Build:** Streak engine: promises kept (tasks done, limits respected) vs broken (skips, open-anyway). Weekly **Hall of Excuses** screen: saved excuses grouped by ISO week, verdict + grant shown, roast-flavoured empty state. Home screen summary: today's tasks, top offenders, current streak.
- **Demo:** Weekly view renders this week's excuses (from Slice 8 demo) correctly.
- **Exit criteria:** Streak increments/decrements match logged events; week rollover tested.

### Slice 10 — Safety & robustness hardening
- **Build:** Self-harm guard hardened (broader phrase list, Tamil/Tanglish variants, false-positive review path, unblock + Tele-MANAS 14416 prominent, no roast text after detection). Never-block list audit (incl. emergency dialer intent). Battery-optimisation/OEM-killer guidance screens (per-OEM instructions: Xiaomi, Samsung, OnePlus…). Service auto-restart handling, boot receiver decision, permission-revoked detection with in-app repair flow. "Not today" + mild mode audited everywhere roasts appear.
- **Demo:** Type a self-harm phrase → roast stops, app unblocked, Tele-MANAS shown. Revoke overlay permission mid-use → app detects and guides repair.
- **Exit criteria:** Safety checklist signed off line-by-line; denial/revocation paths all reachable.

### Slice 11 — Polish & Play Store readiness
- **Build:** Accessibility pass (big buttons ≥56dp, TalkBack labels, font scaling), dark-mode audit, empty/error states everywhere. Store listing assets. Policy declarations: Usage Access, overlay, foreground-service `specialUse` justification, privacy policy (usage data never leaves phone — provable: no analytics SDKs). Internal test track → closed test on real devices (multiple OEMs).
- **Demo:** Closed-track build passes on Samsung/Xiaomi/Pixel test devices.
- **Exit criteria:** Go/no-go on submission listing every declaration ready.

### Post-v1
- AI excuse judge (replaces Slice 8 rules behind the same interface; on-device rules stay as fallback/offline path).
- Accessibility API reconsidered only if Play policy allows — explicitly out of v1.

---

## Slice 0 status

- [x] Flutter scaffold (Android-only, `com.techloft.seriously`), label "Seriously?"
- [x] Riverpod + go_router + Drift stub schema (`UserProfiles`, `BlockRules`, `Tasks`, `UsageSnapshots`, `Excuses`, `StreakEvents`)
- [x] Dark theme: bold yellow + deep indigo, chunky type, big buttons (`lib/core/theme/app_theme.dart`)
- [x] Kotlin `MethodChannel` skeleton: `ping` / `getPlatformInfo` (`MainActivity.kt`)
- [x] `NeverBlockList` in Dart (`lib/core/safety/never_block_list.dart`) and Kotlin (`NeverBlockList.kt`), fail-safe, unit-tested both sides
- [x] Home shell demos DB round-trip + Kotlin ping + guardrail rows
- [x] `flutter analyze` clean · `flutter test` 9/9 pass · Kotlin `NeverBlockListTest` pass · debug APK builds
- [x] UI renders on an Android emulator (screenshot); tap-through on that foldable AVD was blocked by a SystemUI ANR — **user waived agent-side device verification and gave OK** ("go on to next slice, ask me to do it")
- **Gate: OK given by user. Slice 1 built next; real-phone verification is the user's test (see Slice 1 checklist).**

## Slice 1 status — POC: detect one app, show block screen

- [x] Permission explainer screen (`PermissionsScreen`): Usage Access, overlay, notifications, battery — why-it's-needed shown *before* each request/settings button; statuses re-checked on resume; denial = monitoring stays off, app still usable
- [x] App picker (`AppPickerScreen`): launchable apps via `PackageManager`, search, exactly one chosen, persisted in `BlockRules`; never-block apps listed but locked
- [x] Kotlin `MonitorService` foreground service (`specialUse`): polls `UsageStatsManager` events (~700ms), shows native `TYPE_APPLICATION_OVERLAY` block screen (static roast + "Back to work" → HOME) when the chosen app is resumed; never-block + own-app guards via `BlockDecider` (unit-tested)
- [x] Start/stop from Flutter over the platform channel; start gated on 4/4 permissions + chosen app
- [x] `flutter analyze` clean · `flutter test` 14/14 pass · Kotlin `NeverBlockListTest` + `BlockDeciderTest` pass · debug APK builds (`build/app/outputs/flutter-apk/app-debug.apk`)
- [ ] **REAL-PHONE TEST — by user, not agent.** Gate for Slice 2.
  1. Install/run on a real phone (`flutter run`, or install the debug APK above).
  2. Home → **Set up permissions** → grant all 4 (Usage Access, Display over other apps, Notifications, Battery).
  3. **Choose app to block** → pick one app (e.g. Instagram). Note Settings/Phone/Maps rows show `NEVER BLOCK` and cannot be picked.
  4. **Start monitoring** → persistent "Seriously? is watching" notification appears.
  5. Open the chosen app → full-screen indigo/yellow block screen with roast within ~1s.
  6. Tap **Back to work** → lands on the home screen. Re-open the chosen app → blocked again.
  7. Open a *different* app → nothing happens.
  8. Back in Seriously? → **Stop monitoring** → notification disappears; chosen app opens freely again.
  Report back: phone model + Android version, and which step (if any) failed. If it fails, capture `adb logcat` around step 5.
