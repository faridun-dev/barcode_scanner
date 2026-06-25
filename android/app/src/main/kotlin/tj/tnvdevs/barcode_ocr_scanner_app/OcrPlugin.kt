package tj.tnvdevs.barcode_ocr_scanner_app

import android.content.Context
import android.net.Uri
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.latin.TextRecognizerOptions
import io.flutter.plugin.common.MethodChannel
import java.io.File

class OcrPlugin(private val context: Context) {
    companion object {
        const val CHANNEL = "tj.tnvdevs.barcode_ocr_scanner_app/ocr"
    }

    private val recognizer = TextRecognition.getClient(TextRecognizerOptions.DEFAULT_OPTIONS)

    fun recognizeText(imagePath: String, result: MethodChannel.Result) {
        try {
            val image = InputImage.fromFilePath(context, Uri.fromFile(File(imagePath)))
            recognizer.process(image)
                .addOnSuccessListener { visionText ->
                    result.success(visionText.text)
                }
                .addOnFailureListener { e ->
                    result.error("OCR_ERROR", e.message, null)
                }
        } catch (e: Exception) {
            result.error("OCR_ERROR", e.message, null)
        }
    }
}
