import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import '../../features/history/presentation/bloc/history_bloc.dart';
import '../../features/home/presentation/bloc/home_cubit.dart';
import '../../features/ocr/data/datasources/ocr_datasource.dart';
import '../../features/ocr/data/repositories/ocr_repository_impl.dart';
import '../../features/ocr/domain/repositories/ocr_repository.dart';
import '../../features/ocr/presentation/bloc/ocr_bloc.dart';
import '../../features/scanner/data/datasources/scanner_local_datasource.dart';
import '../../features/scanner/data/models/scan_record_model.dart';
import '../../features/scanner/data/repositories/scan_repository_impl.dart';
import '../../features/scanner/domain/repositories/scan_repository.dart';
import '../../features/scanner/domain/usecases/delete_scan_record.dart';
import '../../features/scanner/domain/usecases/get_scan_records.dart';
import '../../features/scanner/domain/usecases/save_scan_record.dart';
import '../../features/scanner/presentation/bloc/scanner_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies(Box<ScanRecordModel> hiveBox) async {
  // Data sources
  sl.registerLazySingleton<ScannerLocalDatasource>(
    () => ScannerLocalDatasourceImpl(hiveBox),
  );
  sl.registerLazySingleton<OcrDatasource>(() => OcrDatasourceImpl());

  // Repositories
  sl.registerLazySingleton<ScanRepository>(
    () => ScanRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<OcrRepository>(
    () => OcrRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => SaveScanRecord(sl()));
  sl.registerLazySingleton(() => GetScanRecords(sl()));
  sl.registerLazySingleton(() => DeleteScanRecord(sl()));

  // BLoCs / Cubits
  sl.registerFactory(() => ScannerBloc());
  sl.registerFactory(() => OcrBloc(
        ocrRepository: sl(),
        saveScanRecord: sl(),
      ));
  sl.registerFactory(() => HistoryBloc(
        getScanRecords: sl(),
        deleteScanRecord: sl(),
      ));
  sl.registerFactory(() => HomeCubit(getScanRecords: sl()));
}
