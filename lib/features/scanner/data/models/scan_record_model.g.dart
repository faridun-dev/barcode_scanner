// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_record_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ScanRecordModelAdapter extends TypeAdapter<ScanRecordModel> {
  @override
  final int typeId = 0;

  @override
  ScanRecordModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ScanRecordModel(
      id: fields[0] as String,
      barcodeValue: fields[1] as String,
      ocrText: fields[2] as String,
      scannedAt: fields[3] as DateTime,
      imagePath: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ScanRecordModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.barcodeValue)
      ..writeByte(2)
      ..write(obj.ocrText)
      ..writeByte(3)
      ..write(obj.scannedAt)
      ..writeByte(4)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScanRecordModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
