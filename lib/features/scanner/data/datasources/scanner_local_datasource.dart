import 'package:hive/hive.dart';
import '../models/scan_record_model.dart';

abstract class ScannerLocalDatasource {
  Future<void> saveRecord(ScanRecordModel model);
  List<ScanRecordModel> getAllRecords();
  Future<void> deleteRecord(String id);
}

class ScannerLocalDatasourceImpl implements ScannerLocalDatasource {
  final Box<ScanRecordModel> _box;
  const ScannerLocalDatasourceImpl(this._box);

  @override
  Future<void> saveRecord(ScanRecordModel model) => _box.put(model.id, model);

  @override
  List<ScanRecordModel> getAllRecords() {
    final records = _box.values.toList();
    records.sort((a, b) => b.scannedAt.compareTo(a.scannedAt));
    return records;
  }

  @override
  Future<void> deleteRecord(String id) => _box.delete(id);
}
