import 'dart:typed_data';
import 'package:equatable/equatable.dart';

sealed class OcrEvent extends Equatable {
  const OcrEvent();
  @override
  List<Object?> get props => [];
}

class OcrProcessingStarted extends OcrEvent {
  final Uint8List imageBytes;
  final String barcodeValue;
  const OcrProcessingStarted({
    required this.imageBytes,
    required this.barcodeValue,
  });
  @override
  List<Object?> get props => [barcodeValue];
}
