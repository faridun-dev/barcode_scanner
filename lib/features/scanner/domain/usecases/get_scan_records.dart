import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/scan_record.dart';
import '../repositories/scan_repository.dart';

class GetScanRecords implements UseCase<List<ScanRecord>, NoParams> {
  final ScanRepository _repository;
  const GetScanRecords(this._repository);

  @override
  Future<Result<List<ScanRecord>>> call(NoParams params) => _repository.getScanRecords();
}
