import Flutter
import UIKit
import Vision

@objc class OcrPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "tj.tnvdevs.barcode_ocr_scanner_app/ocr",
            binaryMessenger: registrar.messenger()
        )
        let instance = OcrPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "recognizeText":
            guard let args = call.arguments as? [String: Any],
                  let imagePath = args["imagePath"] as? String else {
                result(FlutterError(code: "INVALID_ARGS", message: "imagePath is required", details: nil))
                return
            }
            recognizeText(at: imagePath, result: result)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func recognizeText(at imagePath: String, result: @escaping FlutterResult) {
        DispatchQueue.global(qos: .userInitiated).async {
            guard let image = UIImage(contentsOfFile: imagePath),
                  let cgImage = image.cgImage else {
                DispatchQueue.main.async { result("") }
                return
            }

            let request = VNRecognizeTextRequest()
            request.recognitionLevel = .accurate
            request.usesLanguageCorrection = true
            // ru-RU available on iOS 16+; on iOS 15 the Latin model still reads Cyrillic
            if #available(iOS 16, *) {
                request.recognitionLanguages = ["ru-RU", "en-US", "uk-UA"]
            } else {
                request.recognitionLanguages = ["en-US"]
            }

            let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
            do {
                try handler.perform([request])
                let text = (request.results ?? [])
                    .compactMap { $0.topCandidates(1).first?.string }
                    .joined(separator: "\n")
                DispatchQueue.main.async { result(text) }
            } catch {
                DispatchQueue.main.async {
                    result(FlutterError(code: "OCR_ERROR", message: error.localizedDescription, details: nil))
                }
            }
        }
    }
}
