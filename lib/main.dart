import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app/app.dart';
import 'core/di/injection.dart';
import 'features/scanner/data/models/scan_record_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ScanRecordModelAdapter());
  final box = await Hive.openBox<ScanRecordModel>('scan_records');

  await initDependencies(box);

  runApp(const App());
}
