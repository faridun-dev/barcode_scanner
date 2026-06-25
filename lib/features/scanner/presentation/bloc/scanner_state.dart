import 'dart:typed_data';
import 'package:equatable/equatable.dart';

sealed class ScannerState extends Equatable {
  const ScannerState();
  @override
  List<Object?> get props => [];
}

class ScannerInitial extends ScannerState {
  const ScannerInitial();
}

class ScannerScanning extends ScannerState {
  const ScannerScanning();
}

class ScannerDetecting extends ScannerState {
  const ScannerDetecting();
}

class ScannerCaptureSuccess extends ScannerState {
  final String barcodeValue;
  final Uint8List imageBytes;
  const ScannerCaptureSuccess({
    required this.barcodeValue,
    required this.imageBytes,
  });
  @override
  List<Object?> get props => [barcodeValue];
}

class ScannerErrorState extends ScannerState {
  final String message;
  const ScannerErrorState(this.message);
  @override
  List<Object?> get props => [message];
}
