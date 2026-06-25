import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/di/injection.dart';
import '../../features/history/presentation/bloc/history_bloc.dart';
import '../../features/history/presentation/pages/history_page.dart';
import '../../features/history/presentation/pages/scan_detail_page.dart';
import '../../features/home/presentation/bloc/home_cubit.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/ocr/presentation/bloc/ocr_bloc.dart';
import '../../features/ocr/presentation/pages/ocr_processing_page.dart';
import '../../features/scanner/domain/entities/scan_record.dart';
import '../../features/scanner/presentation/bloc/scanner_bloc.dart';
import '../../features/scanner/presentation/pages/scanner_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      pageBuilder: (context, state) => NoTransitionPage(child: const SplashPage()),
    ),
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => NoTransitionPage(
        child: BlocProvider(
          create: (_) => sl<HomeCubit>(),
          child: const HomePage(),
        ),
      ),
    ),
    GoRoute(
      path: '/history',
      pageBuilder: (context, state) => MaterialPage(
        child: BlocProvider(
          create: (_) => sl<HistoryBloc>(),
          child: const HistoryPage(),
        ),
      ),
    ),
    GoRoute(
      path: '/scanner',
      pageBuilder: (context, state) => MaterialPage(
        fullscreenDialog: true,
        child: BlocProvider(
          create: (_) => sl<ScannerBloc>(),
          child: const ScannerPage(),
        ),
      ),
    ),
    GoRoute(
      path: '/ocr-processing',
      pageBuilder: (context, state) {
        final extra = state.extra! as Map<String, dynamic>;
        return MaterialPage(
          child: BlocProvider(
            create: (_) => sl<OcrBloc>(),
            child: OcrProcessingPage(
              imageBytes: extra['imageBytes'] as Uint8List,
              barcodeValue: extra['barcodeValue'] as String,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/scan-detail',
      pageBuilder: (context, state) {
        final record = state.extra! as ScanRecord;
        return MaterialPage(child: ScanDetailPage(record: record));
      },
    ),
  ],
);
