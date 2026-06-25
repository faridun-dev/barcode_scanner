import 'package:equatable/equatable.dart';
import '../../../scanner/domain/entities/scan_record.dart';

sealed class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<ScanRecord> recentScans;
  final int totalScans;
  final int todayScans;

  const HomeLoaded({
    required this.recentScans,
    required this.totalScans,
    required this.todayScans,
  });

  @override
  List<Object?> get props => [recentScans, totalScans, todayScans];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
  @override
  List<Object?> get props => [message];
}
