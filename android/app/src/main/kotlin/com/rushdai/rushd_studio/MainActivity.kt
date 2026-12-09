package com.rushdai.rushd_studio

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // rushd_studio/device → name: e.g. "samsung SM-S918B", sent as
        // X-Device-Name on sign-in so support can recognise the phone.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "rushd_studio/device")
            .setMethodCallHandler { call, result ->
                if (call.method == "name") {
                    result.success("${Build.MANUFACTURER} ${Build.MODEL}")
                } else {
                    result.notImplemented()
                }
            }
    }
}
