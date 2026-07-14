import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';

abstract class RemedialBoardState extends Equatable {
  const RemedialBoardState();

  @override
  List<Object?> get props => [];
}

class RemedialBoardInitial extends RemedialBoardState {
  const RemedialBoardInitial();
}

class RemedialBoardLoading extends RemedialBoardState {
  const RemedialBoardLoading();
}

class RemedialBoardLoaded extends RemedialBoardState {
  final List<TaskEntity> tasks;

  const RemedialBoardLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class RemedialBoardError extends RemedialBoardState {
  final String message;

  const RemedialBoardError(this.message);

  @override
  List<Object?> get props => [message];
}
