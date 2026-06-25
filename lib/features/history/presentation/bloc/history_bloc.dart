import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../scanner/domain/usecases/delete_scan_record.dart';
import '../../../scanner/domain/usecases/get_scan_records.dart';
import '../../../../core/usecases/usecase.dart';
import 'history_event.dart';
import 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final GetScanRecords _getScanRecords;
  final DeleteScanRecord _deleteScanRecord;

  HistoryBloc({
    required GetScanRecords getScanRecords,
    required DeleteScanRecord deleteScanRecord,
  })  : _getScanRecords = getScanRecords,
        _deleteScanRecord = deleteScanRecord,
        super(const HistoryInitial()) {
    on<HistoryLoadRequested>(_onLoadRequested);
    on<HistoryDeleteRequested>(_onDeleteRequested);
  }

  Future<void> _onLoadRequested(
    HistoryLoadRequested event,
    Emitter<HistoryState> emit,
  ) async {
    emit(const HistoryLoading());
    final result = await _getScanRecords(const NoParams());
    result.when(
      success: (records) => records.isEmpty
          ? emit(const HistoryEmpty())
          : emit(HistoryLoaded(records)),
      failure: (msg) => emit(HistoryError(msg)),
    );
  }

  Future<void> _onDeleteRequested(
    HistoryDeleteRequested event,
    Emitter<HistoryState> emit,
  ) async {
    await _deleteScanRecord(event.id);
    add(const HistoryLoadRequested());
  }
}
