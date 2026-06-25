import 'package:hive/hive.dart';
import '../../domain/entities/scan_record.dart';

part 'scan_record_model.g.dart';

@HiveType(typeId: 0)
class ScanRecordModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String barcodeValue;

  @HiveField(2)
  String ocrText;

  @HiveField(3)
  DateTime scannedAt;

  @HiveField(4)
  String? imagePath;

  ScanRecordModel({
    required this.id,
    required this.barcodeValue,
    required this.ocrText,
    required this.scannedAt,
    this.imagePath,
  });

  factory ScanRecordModel.fromEntity(ScanRecord entity) => ScanRecordModel(
        id: entity.id,
        barcodeValue: entity.barcodeValue,
        ocrText: entity.ocrText,
        scannedAt: entity.scannedAt,
        imagePath: entity.imagePath,
      );

  ScanRecord toEntity() => ScanRecord(
        id: id,
        barcodeValue: barcodeValue,
        ocrText: ocrText,
        scannedAt: scannedAt,
        imagePath: imagePath,
      );
}
