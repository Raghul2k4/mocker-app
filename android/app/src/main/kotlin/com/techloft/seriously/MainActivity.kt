package com.techloft.seriously

import android.Manifest
import android.app.AppOpsManager
import android.app.NotificationManager
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.os.Process
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var pendingNotificationResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "ping" -> result.success("pong from Kotlin")
                "getPlatformInfo" -> result.success(
                    mapOf(
                        "platform" to "android",
                        "sdkInt" to Build.VERSION.SDK_INT,
                        "packageName" to packageName,
                        "neverBlockCount" to NeverBlockList.exactPackages.size,
                    ),
                )
                "hasUsageAccess" -> result.success(hasUsageAccess())
                "openUsageAccessSettings" -> {
                    openSettings(Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS))
                    result.success(null)
                }
                "hasOverlayPermission" -> result.success(Settings.canDrawOverlays(this))
                "openOverlaySettings" -> {
                    val intent = Intent(
                        Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                        Uri.parse("package:$packageName"),
                    )
                    openSettings(intent)
                    result.success(null)
                }
                "hasNotificationPermission" -> result.success(hasNotificationPermission())
                "requestNotificationPermission" -> requestNotificationPermission(result)
                "isIgnoringBatteryOptimizations" ->
                    result.success(isIgnoringBatteryOptimizations())
                "openBatteryOptimizationSettings" -> {
                    openBatteryOptimizationSettings()
                    result.success(null)
                }
                "getLaunchableApps" -> result.success(getLaunchableApps())
                "startMonitor" -> startMonitor(call, result)
                "stopMonitor" -> {
                    stopService(Intent(this, MonitorService::class.java))
                    result.success(null)
                }
                "getMonitorStatus" -> result.success(
                    mapOf(
                        "running" to MonitorService.isRunning,
                        "targetPackage" to MonitorService.targetPackage,
                    ),
                )
                else -> result.notImplemented()
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != REQUEST_NOTIFICATIONS) return
        val granted = grantResults.isNotEmpty() &&
            grantResults[0] == PackageManager.PERMISSION_GRANTED
        pendingNotificationResult?.success(granted)
        pendingNotificationResult = null
    }

    private fun hasUsageAccess(): Boolean {
        val appOps = getSystemService(AppOpsManager::class.java) ?: return false
        val mode = appOps.checkOpNoThrow(
            AppOpsManager.OPSTR_GET_USAGE_STATS,
            Process.myUid(),
            packageName,
        )
        return mode == AppOpsManager.MODE_ALLOWED
    }

    private fun hasNotificationPermission(): Boolean {
        val manager = getSystemService(NotificationManager::class.java)
        val enabled = manager?.areNotificationsEnabled() ?: false
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val granted = checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
                PackageManager.PERMISSION_GRANTED
            return granted && enabled
        }
        return enabled
    }

    private fun requestNotificationPermission(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            result.success(hasNotificationPermission())
            return
        }
        if (hasNotificationPermission()) {
            result.success(true)
            return
        }
        pendingNotificationResult = result
        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), REQUEST_NOTIFICATIONS)
    }

    private fun isIgnoringBatteryOptimizations(): Boolean {
        val power = getSystemService(PowerManager::class.java) ?: return false
        return power.isIgnoringBatteryOptimizations(packageName)
    }

    private fun openBatteryOptimizationSettings() {
        try {
            val intent = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS)
                .setData(Uri.parse("package:$packageName"))
            startActivity(intent)
        } catch (_: Exception) {
            openSettings(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
        }
    }

    private fun getLaunchableApps(): List<Map<String, Any?>> {
        val pm = packageManager
        val main = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
        val seen = mutableMapOf<String, String>()
        for (info in pm.queryIntentActivities(main, 0)) {
            val pkg = info.activityInfo.packageName
            if (pkg == packageName || seen.containsKey(pkg)) continue
            val label = info.loadLabel(pm).toString()
            seen[pkg] = label
        }
        return seen.entries
            .sortedBy { it.value.lowercase() }
            .map { (pkg, label) ->
                mapOf(
                    "packageName" to pkg,
                    "label" to label,
                    "neverBlock" to NeverBlockList.isNeverBlock(this, pkg),
                )
            }
    }

    private fun startMonitor(call: MethodCall, result: MethodChannel.Result) {
        val target = call.argument<String>("packageName").orEmpty()
        if (target.isEmpty()) {
            result.error("BAD_ARGS", "packageName is required", null)
            return
        }
        if (NeverBlockList.isNeverBlock(this, target)) {
            result.error("NEVER_BLOCK", "This app can never be blocked: $target", null)
            return
        }
        val intent = Intent(this, MonitorService::class.java).apply {
            putExtra(MonitorService.EXTRA_TARGET_PACKAGE, target)
            putExtra(
                MonitorService.EXTRA_ROAST_MESSAGE,
                call.argument<String>("roastMessage"),
            )
            putExtra(MonitorService.EXTRA_APP_LABEL, call.argument<String>("appLabel"))
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(intent)
        } else {
            startService(intent)
        }
        result.success(null)
    }

    private fun openSettings(intent: Intent) {
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        try {
            startActivity(intent)
        } catch (_: Exception) {
            // No handler on this device; the Dart side re-checks on resume.
        }
    }

    private companion object {
        const val CHANNEL = "com.techloft.seriously/platform"
        const val REQUEST_NOTIFICATIONS = 7001
    }
}
