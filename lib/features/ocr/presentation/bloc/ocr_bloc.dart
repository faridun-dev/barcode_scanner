import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../scanner/domain/entities/scan_record.dart';
import '../../../scanner/domain/usecases/save_scan_record.dart';
import '../../domain/repositories/ocr_repository.dart';
import 'ocr_event.dart';
import 'ocr_state.dart';

class OcrBloc extends Bloc<OcrEvent, OcrState> {
  final OcrRepository _ocrRepository;
  final SaveScanRecord _saveScanRecord;

  OcrBloc({
    required OcrRepository ocrRepository,
    required SaveScanRecord saveScanRecord,
  })  : _ocrRepository = ocrRepository,
        _saveScanRecord = saveScanRecord,
        super(const OcrInitial()) {
    on<OcrProcessingStarted>(_onProcessingStarted);
  }

  Future<void> _onProcessingStarted(
    OcrProcessingStarted event,
    Emitter<OcrState> emit,
  ) async {
    emit(const OcrProcessing());

    final imageId = const Uuid().v4();

    final ocrResult = await _ocrRepository.processImage(event.imageBytes, imageId);

    final record = ocrResult.when(
      success: (data) => ScanRecord(
        id: imageId,
        barcodeValue: event.barcodeValue,
        ocrText: data.text.isNotEmpty ? data.text : 'No text detected',
        scannedAt: DateTime.now(),
        imagePath: data.imagePath,
      ),
      failure: (_) => ScanRecord(
        id: imageId,
        barcodeValue: event.barcodeValue,
        ocrText: 'OCR failed — text could not be extracted',
        scannedAt: DateTime.now(),
      ),
    );

    final saveResult = await _saveScanRecord(record);

    saveResult.when(
      success: (_) => emit(OcrSuccess(record)),
      failure: (msg) => emit(OcrFailure(msg)),
    );
  }
}
