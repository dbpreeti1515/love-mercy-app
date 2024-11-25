package com.inloveandmercy.inloveandmercy

import android.app.Activity
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterFragmentActivity

import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.view.WindowManager

class MainActivity : FlutterFragmentActivity() {
    private val CHANNEL = "com.inloveandmercy.screenshot"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "enableScreenshotRestriction" -> {
                    enableScreenshotRestriction()
                    result.success("Screenshot restriction enabled")
                }
                "disableScreenshotRestriction" -> {
                    disableScreenshotRestriction()
                    result.success("Screenshot restriction disabled")
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun enableScreenshotRestriction() {
        runOnUiThread {
            window.setFlags(
                    WindowManager.LayoutParams.FLAG_SECURE,
                    WindowManager.LayoutParams.FLAG_SECURE
            )
        }
    }

    private fun disableScreenshotRestriction() {
        runOnUiThread {
            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        }
    }
}
