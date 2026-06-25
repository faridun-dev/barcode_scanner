import 'package:equatable/equatable.dart';

class ScanRecord extends Equatable {
  final String id;
  final String barcodeValue;
  final String ocrText;
  final DateTime scannedAt;
  final String? imagePath;

  const ScanRecord({
    required this.id,
    required this.barcodeValue,
    required this.ocrText,
    required this.scannedAt,
    this.imagePath,
  });

  @override
  List<Object?> get props => [id, barcodeValue, ocrText, scannedAt, imagePath];
}
