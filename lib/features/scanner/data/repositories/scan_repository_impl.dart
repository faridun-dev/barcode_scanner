import '../../../../core/result/result.dart';
import '../../domain/entities/scan_record.dart';
import '../../domain/repositories/scan_repository.dart';
import '../datasources/scanner_local_datasource.dart';
import '../models/scan_record_model.dart';

class ScanRepositoryImpl implements ScanRepository {
  final ScannerLocalDatasource _datasource;
  const ScanRepositoryImpl(this._datasource);

  @override
  Future<Result<void>> saveScanRecord(ScanRecord record) async {
    try {
      await _datasource.saveRecord(ScanRecordModel.fromEntity(record));
      return const Success(null);
    } catch (e) {
      return Failure('Failed to save record: $e');
    }
  }

  @override
  Future<Result<List<ScanRecord>>> getScanRecords() async {
    try {
      final models = _datasource.getAllRecords();
      return Success(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Failure('Failed to load records: $e');
    }
  }

  @override
  Future<Result<void>> deleteScanRecord(String id) async {
    try {
      await _datasource.deleteRecord(id);
      return const Success(null);
    } catch (e) {
      return Failure('Failed to delete record: $e');
    }
  }
}
