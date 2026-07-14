import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import 'remedial_board_event.dart';
import 'remedial_board_state.dart';

class RemedialBoardBloc extends Bloc<RemedialBoardEvent, RemedialBoardState> {
  final GetTasksUseCase _getTasksUseCase;

  RemedialBoardBloc({required this._getTasksUseCase})
    : super(const RemedialBoardInitial()) {
    on<RemedialBoardLoadRequested>(_onLoadRequested);
    on<RemedialBoardRetried>(_onRetried);
  }

  Future<void> _onLoadRequested(
    RemedialBoardLoadRequested event,
    Emitter<RemedialBoardState> emit,
  ) async {
    emit(const RemedialBoardLoading());
    await _fetchTasks(event.childId, emit);
  }

  Future<void> _onRetried(
    RemedialBoardRetried event,
    Emitter<RemedialBoardState> emit,
  ) async {
    emit(const RemedialBoardLoading());
    await _fetchTasks(event.childId, emit);
  }

  Future<void> _fetchTasks(
    String childId,
    Emitter<RemedialBoardState> emit,
  ) async {
    final result = await _getTasksUseCase(GetTasksParams(childId: childId));

    result.fold(
      (failure) => emit(RemedialBoardError(failure.message)),
      (tasks) => emit(RemedialBoardLoaded(tasks)),
    );
  }
}
