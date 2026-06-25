import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

abstract class OcrDatasource {
  Future<({String text, String imagePath})> processImage(
    Uint8List imageBytes,
    String imageId,
  );
}

class OcrDatasourceImpl implements OcrDatasource {
  static const _channel = MethodChannel('tj.tnvdevs.barcode_ocr_scanner_app/ocr');

  @override
  Future<({String text, String imagePath})> processImage(
    Uint8List imageBytes,
    String imageId,
  ) async {
    final appDir = await getApplicationDocumentsDirectory();
    final scansDir = Directory(p.join(appDir.path, 'scans'));
    if (!await scansDir.exists()) {
      await scansDir.create(recursive: true);
    }

    final imagePath = p.join(scansDir.path, '$imageId.jpg');
    await File(imagePath).writeAsBytes(imageBytes);

    try {
      final text = await _channel.invokeMethod<String>(
        'recognizeText',
        {'imagePath': imagePath},
      );
      return (text: text ?? '', imagePath: imagePath);
    } on PlatformException {
      return (text: '', imagePath: imagePath);
    }
  }
}
