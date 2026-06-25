package tj.tnvdevs.barcode_ocr_scanner_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val plugin = OcrPlugin(applicationContext)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, OcrPlugin.CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "recognizeText" -> {
                        val imagePath = call.argument<String>("imagePath")
                        if (imagePath != null) {
                            plugin.recognizeText(imagePath, result)
                        } else {
                            result.error("INVALID_ARGS", "imagePath is required", null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
