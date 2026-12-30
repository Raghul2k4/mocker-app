package com.techloft.seriously

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.Color
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.provider.Settings
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import android.util.TypedValue

/**
 * Slice 1 POC foreground service.
 *
 * Polls [UsageStatsManager] events for the most recently resumed activity;
 * when it is the single user-chosen app, shows a native full-screen
 * overlay ("Back to work" -> HOME). No Accessibility API (per plan).
 */
class MonitorService : Service() {
    private val handler = Handler(Looper.getMainLooper())
    private var overlayView: View? = null
    private var lastPollMillis: Long = System.currentTimeMillis()
    private var lastForegroundPackage: String? = null

    private val poller = object : Runnable {
        override fun run() {
            pollOnce()
            handler.postDelayed(this, POLL_INTERVAL_MS)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val target = intent?.getStringExtra(EXTRA_TARGET_PACKAGE).orEmpty()
        val roast = intent?.getStringExtra(EXTRA_ROAST_MESSAGE)
            ?: "You picked this app to block. Go do the thing you promised."
        val appLabel = intent?.getStringExtra(EXTRA_APP_LABEL).orEmpty()

        // Fail-safe: never monitor a never-block app, even if asked to.
        if (target.isEmpty() || NeverBlockList.isNeverBlockPackage(target)) {
            stopSelf()
            return START_NOT_STICKY
        }

        targetPackage = target
        roastMessage = roast
        MonitorService.appLabel = appLabel
        lastPollMillis = System.currentTimeMillis()
        startForegroundCompat()
        isRunning = true
        handler.removeCallbacks(poller)
        handler.post(poller)
        return START_STICKY
    }

    override fun onDestroy() {
        handler.removeCallbacks(poller)
        dismissOverlay()
        isRunning = false
        targetPackage = null
        super.onDestroy()
    }

    private fun pollOnce() {
        val target = targetPackage ?: return
        val now = System.currentTimeMillis()
        try {
            val usm = getSystemService(USAGE_STATS_SERVICE) as? UsageStatsManager ?: return
            val events = usm.queryEvents(lastPollMillis.coerceAtMost(now), now)
            val event = UsageEvents.Event()
            while (events.hasNextEvent()) {
                events.getNextEvent(event)
                // ACTIVITY_RESUMED == 1 (MOVE_TO_FOREGROUND pre-API 29).
                if (event.eventType == UsageEvents.Event.ACTIVITY_RESUMED) {
                    lastForegroundPackage = event.packageName
                }
            }
        } catch (_: SecurityException) {
            // Usage access revoked mid-run: stop showing anything.
            dismissOverlay()
        }
        lastPollMillis = now

        val neverBlock = NeverBlockList.isNeverBlock(this, target)
        val shouldShow = BlockDecider.shouldShowOverlay(
            foregroundPackage = lastForegroundPackage,
            targetPackage = target,
            ownPackage = packageName,
            isNeverBlock = neverBlock,
        )
        if (shouldShow) {
            if (overlayView == null) showOverlay()
        } else {
            dismissOverlay()
        }
    }

    private fun showOverlay() {
        if (!Settings.canDrawOverlays(this)) {
            stopSelf()
            return
        }
        val wm = getSystemService(WINDOW_SERVICE) as WindowManager
        val density = resources.displayMetrics.density
        fun dp(v: Int) = (v * density).toInt()

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(dp(24), dp(24), dp(24), dp(24))
            setBackgroundColor(Color.parseColor("#171238"))
        }
        val title = TextView(this).apply {
            text = "SERIOUSLY?"
            setTextColor(Color.parseColor("#FFD60A"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 40f)
            gravity = Gravity.CENTER
            typeface = android.graphics.Typeface.DEFAULT_BOLD
        }
        val roast = TextView(this).apply {
            text = roastMessage
            setTextColor(Color.WHITE)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 24f)
            gravity = Gravity.CENTER
            setPadding(0, dp(20), 0, dp(28))
        }
        val button = Button(this).apply {
            text = "Back to work"
            setTextColor(Color.parseColor("#171238"))
            setBackgroundColor(Color.parseColor("#FFD60A"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f)
            typeface = android.graphics.Typeface.DEFAULT_BOLD
            minimumHeight = dp(72)
            setOnClickListener {
                dismissOverlay()
                goHome()
            }
        }
        root.addView(title)
        root.addView(roast)
        root.addView(button)

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
            PixelFormat.TRANSLUCENT,
        )
        params.gravity = Gravity.CENTER
        try {
            wm.addView(root, params)
            overlayView = root
        } catch (_: Exception) {
            overlayView = null
        }
    }

    private fun dismissOverlay() {
        val view = overlayView ?: return
        overlayView = null
        try {
            (getSystemService(WINDOW_SERVICE) as WindowManager).removeView(view)
        } catch (_: Exception) {
            // Already removed.
        }
    }

    private fun goHome() {
        val intent = Intent(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_HOME)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        startActivity(intent)
    }

    private fun startForegroundCompat() {
        val channelId = "seriously_monitor"
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(NotificationManager::class.java)
            manager?.createNotificationChannel(
                NotificationChannel(
                    channelId,
                    "Seriously? monitoring",
                    NotificationManager.IMPORTANCE_LOW,
                ),
            )
        }
        val notification: Notification = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, channelId)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
            .setContentTitle("Seriously? is watching")
            .setContentText(
                if (appLabel.isNotEmpty()) "Blocking $appLabel when you open it."
                else "Blocking a distracting app when you open it.",
            )
            .setSmallIcon(android.R.drawable.ic_lock_lock)
            .setOngoing(true)
            .build()

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE,
            )
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    companion object {
        const val EXTRA_TARGET_PACKAGE = "targetPackage"
        const val EXTRA_ROAST_MESSAGE = "roastMessage"
        const val EXTRA_APP_LABEL = "appLabel"

        private const val NOTIFICATION_ID = 1001
        private const val POLL_INTERVAL_MS = 700L

        @Volatile var isRunning: Boolean = false
        @Volatile var targetPackage: String? = null
        @Volatile var roastMessage: String =
            "You picked this app to block. Go do the thing you promised."
        @Volatile var appLabel: String = ""
    }
}
