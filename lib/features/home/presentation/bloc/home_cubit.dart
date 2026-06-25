import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../scanner/domain/usecases/get_scan_records.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetScanRecords _getScanRecords;

  HomeCubit({required GetScanRecords getScanRecords})
      : _getScanRecords = getScanRecords,
        super(const HomeInitial());

  Future<void> loadData() async {
    emit(const HomeLoading());
    final result = await _getScanRecords(const NoParams());
    result.when(
      success: (records) {
        final now = DateTime.now();
        final todayCount = records.where((r) {
          return r.scannedAt.year == now.year &&
              r.scannedAt.month == now.month &&
              r.scannedAt.day == now.day;
        }).length;

        emit(HomeLoaded(
          recentScans: records.take(3).toList(),
          totalScans: records.length,
          todayScans: todayCount,
        ));
      },
      failure: (msg) => emit(HomeError(msg)),
    );
  }
}
