import 'dart:typed_data';
import 'package:equatable/equatable.dart';

sealed class ScannerEvent extends Equatable {
  const ScannerEvent();
  @override
  List<Object?> get props => [];
}

class ScannerStarted extends ScannerEvent {
  const ScannerStarted();
}

class ScannerBarcodeDetecting extends ScannerEvent {
  const ScannerBarcodeDetecting();
}

class ScannerCaptureCompleted extends ScannerEvent {
  final String barcodeValue;
  final Uint8List imageBytes;
  const ScannerCaptureCompleted({
    required this.barcodeValue,
    required this.imageBytes,
  });
  @override
  List<Object?> get props => [barcodeValue];
}

class ScannerFailed extends ScannerEvent {
  final String message;
  const ScannerFailed(this.message);
  @override
  List<Object?> get props => [message];
}

class ScannerReset extends ScannerEvent {
  const ScannerReset();
}
