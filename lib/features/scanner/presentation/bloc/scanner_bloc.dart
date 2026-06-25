import 'package:flutter_bloc/flutter_bloc.dart';
import 'scanner_event.dart';
import 'scanner_state.dart';

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  ScannerBloc() : super(const ScannerInitial()) {
    on<ScannerStarted>(_onStarted);
    on<ScannerBarcodeDetecting>(_onDetecting);
    on<ScannerCaptureCompleted>(_onCaptureCompleted);
    on<ScannerFailed>(_onFailed);
    on<ScannerReset>(_onReset);
  }

  void _onStarted(ScannerStarted event, Emitter<ScannerState> emit) =>
      emit(const ScannerScanning());

  void _onDetecting(ScannerBarcodeDetecting event, Emitter<ScannerState> emit) =>
      emit(const ScannerDetecting());

  void _onCaptureCompleted(ScannerCaptureCompleted event, Emitter<ScannerState> emit) =>
      emit(ScannerCaptureSuccess(
        barcodeValue: event.barcodeValue,
        imageBytes: event.imageBytes,
      ));

  void _onFailed(ScannerFailed event, Emitter<ScannerState> emit) =>
      emit(ScannerErrorState(event.message));

  void _onReset(ScannerReset event, Emitter<ScannerState> emit) =>
      emit(const ScannerScanning());
}
