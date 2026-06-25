import 'package:equatable/equatable.dart';
import '../../../scanner/domain/entities/scan_record.dart';

sealed class OcrState extends Equatable {
  const OcrState();
  @override
  List<Object?> get props => [];
}

class OcrInitial extends OcrState {
  const OcrInitial();
}

class OcrProcessing extends OcrState {
  const OcrProcessing();
}

class OcrSuccess extends OcrState {
  final ScanRecord record;
  const OcrSuccess(this.record);
  @override
  List<Object?> get props => [record];
}

class OcrFailure extends OcrState {
  final String message;
  const OcrFailure(this.message);
  @override
  List<Object?> get props => [message];
}
