import 'dart:typed_data';
import '../../../../core/result/result.dart';

abstract class OcrRepository {
  Future<Result<({String text, String imagePath})>> processImage(
    Uint8List imageBytes,
    String imageId,
  );
}
