package com.ekrembulbul.ezanvakti

import android.content.pm.PackageManager.PERMISSION_DENIED
import android.content.pm.PackageManager.PERMISSION_GRANTED
import org.junit.Assert.assertEquals
import org.junit.Test

class CameraPermissionOutcomeTest {
    private fun outcome(vararg results: Int, canAskAgain: Boolean) =
        CameraPermissionChannel.outcome(results, canAskAgain)

    @Test
    fun grantedPermissionIsGranted() =
        assertEquals("granted", outcome(PERMISSION_GRANTED, canAskAgain = false))

    @Test
    fun firstDenialCanBeAskedAgain() =
        assertEquals("askable", outcome(PERMISSION_DENIED, canAskAgain = true))

    @Test
    fun permanentDenialNeedsSettings() =
        assertEquals("blocked", outcome(PERMISSION_DENIED, canAskAgain = false))

    /** Sistem isteği kestiyse kullanıcı reddetmemiştir. */
    @Test
    fun interruptedRequestIsNotADenial() =
        assertEquals("askable", outcome(canAskAgain = false))
}
