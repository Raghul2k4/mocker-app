/// Dart mirror of the Kotlin `NeverBlockList`.
///
/// SAFETY RULE (all slices): these apps must NEVER be blocked, in the picker
/// UI or in the foreground service. Keep this list and the Kotlin one in
/// sync, and bias towards over-matching (fail-safe = never block).
/// Slice 10 audits/extends it (OEM variants, payment apps, emergency).
abstract final class NeverBlockList {
  static const Set<String> exactPackages = {
    // Phone / dialer / telecom
    'com.android.dialer',
    'com.google.android.dialer',
    'com.samsung.android.dialer',
    'com.samsung.android.app.telephonyui',
    'org.lineageos.dialer',
    'com.android.phone',
    'com.android.server.telecom',
    'com.google.android.telecom',
    // SMS
    'com.google.android.apps.messaging',
    'com.android.mms',
    'com.samsung.android.messaging',
    // Emergency
    'com.android.emergency',
    'com.samsung.android.emergency',
    // Settings
    'com.android.settings',
    'com.samsung.android.settings',
    'com.miui.securitycenter', // hosts settings/security on some Xiaomi builds
    // Maps
    'com.google.android.apps.maps',
    'com.waze',
    'org.osmandroid',
    'com.here.app.maps',
    // Payment / UPI
    'com.google.android.apps.nbu.paisa.user', // GPay (India)
    'com.phonepe.app',
    'net.one97.paytm',
    'in.gov.bhimupi',
    'com.samsung.android.spay',
  };

  /// True when [packageName] must never be blocked.
  static bool isNeverBlock(String packageName) {
    final pkg = packageName.trim().toLowerCase();
    if (pkg.isEmpty) return true; // fail-safe: unknown/empty is never blocked
    if (exactPackages.contains(pkg)) return true;
    // OEM dialer variants, e.g. com.oplus.dialer, com.coloros.dialer.
    if (pkg.contains('.dialer')) return true;
    // OEM settings variants, e.g. com.oplus.settings, com.coloros.settings.
    if (pkg.endsWith('.settings')) return true;
    // OEM SMS variants, e.g. com.oplus.messaging, com.miui.messaging.
    if (pkg.endsWith('.messaging')) return true;
    return false;
  }

  /// Inverse helper for picker/code clarity.
  static bool isBlockable(String packageName) => !isNeverBlock(packageName);
}
