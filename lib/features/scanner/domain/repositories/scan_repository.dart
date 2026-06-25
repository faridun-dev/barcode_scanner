import '../../../../core/result/result.dart';
import '../entities/scan_record.dart';

abstract class ScanRepository {
  Future<Result<void>> saveScanRecord(ScanRecord record);
  Future<Result<List<ScanRecord>>> getScanRecords();
  Future<Result<void>> deleteScanRecord(String id);
}
