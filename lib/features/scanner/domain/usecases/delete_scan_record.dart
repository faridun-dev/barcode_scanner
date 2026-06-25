import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/scan_repository.dart';

class DeleteScanRecord implements UseCase<void, String> {
  final ScanRepository _repository;
  const DeleteScanRecord(this._repository);

  @override
  Future<Result<void>> call(String params) => _repository.deleteScanRecord(params);
}
