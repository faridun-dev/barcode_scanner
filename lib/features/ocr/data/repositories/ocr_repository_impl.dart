import 'dart:typed_data';
import '../../../../core/result/result.dart';
import '../../domain/repositories/ocr_repository.dart';
import '../datasources/ocr_datasource.dart';

class OcrRepositoryImpl implements OcrRepository {
  final OcrDatasource _datasource;
  const OcrRepositoryImpl(this._datasource);

  @override
  Future<Result<({String text, String imagePath})>> processImage(
    Uint8List imageBytes,
    String imageId,
  ) async {
    try {
      final result = await _datasource.processImage(imageBytes, imageId);
      return Success(result);
    } catch (e) {
      return Failure('OCR processing failed: $e');
    }
  }
}
