package com.techloft.seriously

/**
 * Pure decision used by [MonitorService] (unit-tested on the JVM).
 * Slice 1 POC rule: show the block overlay only when the single chosen
 * app is in the foreground.
 */
object BlockDecider {
    fun shouldShowOverlay(
        foregroundPackage: String?,
        targetPackage: String?,
        ownPackage: String,
        isNeverBlock: Boolean,
    ): Boolean {
        if (foregroundPackage.isNullOrEmpty() || targetPackage.isNullOrEmpty()) return false
        if (isNeverBlock) return false
        if (foregroundPackage == ownPackage) return false
        return foregroundPackage == targetPackage
    }
}
