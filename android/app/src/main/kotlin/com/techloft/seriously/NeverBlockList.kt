package com.techloft.seriously

import android.content.Context
import android.content.pm.ApplicationInfo
import java.util.Locale

/**
 * Kotlin source of truth for the never-block safety rule.
 *
 * SAFETY RULE (all slices): these apps must NEVER be blocked — by the
 * picker UI or by the foreground service. Mirrors the Dart
 * `NeverBlockList`; keep both in sync. Bias towards over-matching
 * (fail-safe = never block). Slice 10 audits/extends this list.
 */
object NeverBlockList {
    val exactPackages: Set<String> = setOf(
        // Phone / dialer / telecom
        "com.android.dialer",
        "com.google.android.dialer",
        "com.samsung.android.dialer",
        "com.samsung.android.app.telephonyui",
        "org.lineageos.dialer",
        "com.android.phone",
        "com.android.server.telecom",
        "com.google.android.telecom",
        // SMS
        "com.google.android.apps.messaging",
        "com.android.mms",
        "com.samsung.android.messaging",
        // Emergency
        "com.android.emergency",
        "com.samsung.android.emergency",
        // Settings
        "com.android.settings",
        "com.samsung.android.settings",
        "com.miui.securitycenter", // hosts settings/security on some Xiaomi builds
        // Maps
        "com.google.android.apps.maps",
        "com.waze",
        "org.osmandroid",
        "com.here.app.maps",
        // Payment / UPI
        "com.google.android.apps.nbu.paisa.user", // GPay (India)
        "com.phonepe.app",
        "net.one97.paytm",
        "in.gov.bhimupi",
        "com.samsung.android.spay",
    )

    fun isNeverBlockPackage(packageName: String): Boolean {
        val pkg = packageName.trim().lowercase(Locale.US)
        if (pkg.isEmpty()) return true // fail-safe
        if (pkg in exactPackages) return true
        if (pkg.contains(".dialer")) return true // OEM dialer variants
        if (pkg.endsWith(".settings")) return true // OEM settings variants
        if (pkg.endsWith(".messaging")) return true // OEM SMS variants
        return false
    }

    /**
     * Package-name rules plus the Android app category (maps etc.).
     * Unknown packages are treated as never-block (fail-safe).
     */
    fun isNeverBlock(context: Context, packageName: String): Boolean {
        if (isNeverBlockPackage(packageName)) return true
        return try {
            val info = context.packageManager.getApplicationInfo(packageName, 0)
            info.category == ApplicationInfo.CATEGORY_MAPS
        } catch (_: Exception) {
            true
        }
    }
}
