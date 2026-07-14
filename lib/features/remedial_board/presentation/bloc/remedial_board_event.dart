import 'package:equatable/equatable.dart';

abstract class RemedialBoardEvent extends Equatable {
  const RemedialBoardEvent();

  @override
  List<Object?> get props => [];
}

class RemedialBoardLoadRequested extends RemedialBoardEvent {
  final String childId;

  const RemedialBoardLoadRequested(this.childId);

  @override
  List<Object?> get props => [childId];
}

class RemedialBoardRetried extends RemedialBoardEvent {
  final String childId;

  const RemedialBoardRetried(this.childId);

  @override
  List<Object?> get props => [childId];
}
