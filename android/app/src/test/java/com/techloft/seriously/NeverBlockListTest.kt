package com.techloft.seriously

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class NeverBlockListTest {
    @Test
    fun `critical apps are never blockable`() {
        val neverBlock = listOf(
            "com.android.dialer",
            "com.google.android.dialer",
            "com.android.settings",
            "com.samsung.android.settings",
            "com.google.android.apps.messaging",
            "com.google.android.apps.maps",
            "com.google.android.apps.nbu.paisa.user",
            "com.phonepe.app",
            "com.oplus.settings",
            "com.coloros.dialer",
        )
        neverBlock.forEach { pkg ->
            assertTrue("$pkg must be never-block", NeverBlockList.isNeverBlockPackage(pkg))
        }
    }

    @Test
    fun `distracting apps remain blockable`() {
        val blockable = listOf(
            "com.instagram.android",
            "com.google.android.youtube",
            "com.netflix.mediaclient",
        )
        blockable.forEach { pkg ->
            assertFalse("$pkg must be blockable", NeverBlockList.isNeverBlockPackage(pkg))
        }
    }

    @Test
    fun `empty package fails safe to never block`() {
        assertTrue(NeverBlockList.isNeverBlockPackage(""))
        assertTrue(NeverBlockList.isNeverBlockPackage("  "))
    }
}
