import 'package:equatable/equatable.dart';

sealed class HistoryEvent extends Equatable {
  const HistoryEvent();
  @override
  List<Object?> get props => [];
}

class HistoryLoadRequested extends HistoryEvent {
  const HistoryLoadRequested();
}

class HistoryDeleteRequested extends HistoryEvent {
  final String id;
  const HistoryDeleteRequested(this.id);
  @override
  List<Object?> get props => [id];
}
