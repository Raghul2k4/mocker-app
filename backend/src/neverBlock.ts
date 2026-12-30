/**
 * Server mirror of the Dart/Kotlin NeverBlockList (keep in sync).
 * Phone/dialer, SMS, emergency, maps, payment/UPI and Settings apps can
 * never be blocked — enforced here too, not just in the app.
 */
export const NEVER_BLOCK_EXACT = new Set([
  'com.android.dialer',
  'com.google.android.dialer',
  'com.samsung.android.dialer',
  'com.samsung.android.app.telephonyui',
  'org.lineageos.dialer',
  'com.android.phone',
  'com.android.server.telecom',
  'com.google.android.telecom',
  'com.google.android.apps.messaging',
  'com.android.mms',
  'com.samsung.android.messaging',
  'com.android.emergency',
  'com.samsung.android.emergency',
  'com.android.settings',
  'com.samsung.android.settings',
  'com.miui.securitycenter',
  'com.google.android.apps.maps',
  'com.waze',
  'org.osmandroid',
  'com.here.app.maps',
  'com.google.android.apps.nbu.paisa.user',
  'com.phonepe.app',
  'net.one97.paytm',
  'in.gov.bhimupi',
  'com.samsung.android.spay',
]);

export function isNeverBlock(packageName: string): boolean {
  const pkg = packageName.trim().toLowerCase();
  if (pkg.length === 0) return true; // fail-safe
  if (NEVER_BLOCK_EXACT.has(pkg)) return true;
  if (pkg.includes('.dialer')) return true;
  if (pkg.endsWith('.settings')) return true;
  if (pkg.endsWith('.messaging')) return true;
  return false;
}
