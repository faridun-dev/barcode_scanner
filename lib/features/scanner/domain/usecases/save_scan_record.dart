import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/scan_record.dart';
import '../repositories/scan_repository.dart';

class SaveScanRecord implements UseCase<void, ScanRecord> {
  final ScanRepository _repository;
  const SaveScanRecord(this._repository);

  @override
  Future<Result<void>> call(ScanRecord params) => _repository.saveScanRecord(params);
}
