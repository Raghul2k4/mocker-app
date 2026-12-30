package com.techloft.seriously

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class BlockDeciderTest {
    private val own = "com.techloft.seriously"
    private val target = "com.instagram.android"

    @Test
    fun `shows only for chosen app in foreground`() {
        assertTrue(BlockDecider.shouldShowOverlay(target, target, own, isNeverBlock = false))
        assertFalse(
            BlockDecider.shouldShowOverlay(
                "com.google.android.youtube", target, own, isNeverBlock = false,
            ),
        )
    }

    @Test
    fun `never shows for own app`() {
        assertFalse(BlockDecider.shouldShowOverlay(own, target, own, isNeverBlock = false))
        assertFalse(BlockDecider.shouldShowOverlay(own, own, own, isNeverBlock = false))
    }

    @Test
    fun `never shows for never-block or unknown`() {
        assertFalse(
            BlockDecider.shouldShowOverlay(target, target, own, isNeverBlock = true),
        )
        assertFalse(BlockDecider.shouldShowOverlay(null, target, own, isNeverBlock = false))
        assertFalse(BlockDecider.shouldShowOverlay(target, null, own, isNeverBlock = false))
        assertFalse(BlockDecider.shouldShowOverlay("", target, own, isNeverBlock = false))
    }
}
