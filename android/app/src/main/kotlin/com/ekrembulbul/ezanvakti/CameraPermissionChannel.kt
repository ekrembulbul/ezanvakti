package com.ekrembulbul.ezanvakti

import android.Manifest
import android.app.Activity
import android.content.pm.PackageManager
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/** QR görevinin kamera izni. Yanıtlar Dart'taki `CameraPermission` adlarıdır. */
class CameraPermissionChannel(private val activity: Activity) {
    companion object {
        const val CHANNEL = "com.ekrembulbul.ezanvakti/camera_permission"

        /** Eklentilerin istek kodlarıyla çakışmamalı (mobile_scanner: 0x0786). */
        const val REQUEST_CODE = 0x4543

        private const val GRANTED = "granted"
        private const val ASKABLE = "askable"
        private const val BLOCKED = "blocked"

        /** İstek yarıda kesildiyse sonuç boş gelir: cevap verilmemiştir,
         *  yeniden sorulabilir. Retten sonra gerekçe gösterilemiyorsa sistem
         *  artık pencereyi açmıyordur. */
        fun outcome(grantResults: IntArray, canAskAgain: Boolean): String = when {
            grantResults.isEmpty() -> ASKABLE
            grantResults[0] == PackageManager.PERMISSION_GRANTED -> GRANTED
            canAskAgain -> ASKABLE
            else -> BLOCKED
        }
    }

    private var pending: MethodChannel.Result? = null

    fun register(engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "status" -> result.success(if (isGranted()) GRANTED else ASKABLE)
                "request" -> request(result)
                else -> result.notImplemented()
            }
        }
    }

    fun onResult(requestCode: Int, grantResults: IntArray) {
        if (requestCode != REQUEST_CODE) return
        val canAskAgain = activity.shouldShowRequestPermissionRationale(Manifest.permission.CAMERA)
        pending?.success(outcome(grantResults, canAskAgain))
        pending = null
    }

    private fun isGranted() =
        activity.checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED

    private fun request(result: MethodChannel.Result) {
        if (isGranted()) return result.success(GRANTED)
        // Pencere zaten açık: yeni istek onu iptal ederdi.
        if (pending != null) return result.success(ASKABLE)
        pending = result
        activity.requestPermissions(arrayOf(Manifest.permission.CAMERA), REQUEST_CODE)
    }
}
