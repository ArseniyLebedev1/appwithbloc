import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc({
    required GetTasks getTasks,
    required AddTask addTask,
    required ToggleTask toggleTask,
    required DeleteTask deleteTask,
  }) : _getTasks = getTasks,
       _addTask = addTask,
       _toggleTask = toggleTask,
       _deleteTask = deleteTask,
       super(const TasksState()) {
    on<TasksStarted>(_onStarted);
    on<TaskAdded>(_onTaskAdded);
    on<TaskToggled>(_onTaskToggled);
    on<TaskDeleted>(_onTaskDeleted);
  }

  final GetTasks _getTasks;
  final AddTask _addTask;
  final ToggleTask _toggleTask;
  final DeleteTask _deleteTask;

  Future<void> _onStarted(TasksStarted event, Emitter<TasksState> emit) async {
    emit(state.copyWith(status: TasksStatus.loading, errorMessage: null));

    try {
      final tasks = await _getTasks();
      emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
    } on Exception catch (error) {
      emit(
        state.copyWith(
          status: TasksStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onTaskAdded(TaskAdded event, Emitter<TasksState> emit) async {
    emit(state.copyWith(status: TasksStatus.loading, errorMessage: null));

    try {
      final task = await _addTask(event.title);
      emit(
        state.copyWith(
          status: TasksStatus.success,
          tasks: [task, ...state.tasks],
        ),
      );
    } on Exception catch (error) {
      emit(
        state.copyWith(
          status: TasksStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onTaskToggled(
    TaskToggled event,
    Emitter<TasksState> emit,
  ) async {
    try {
      final updatedTask = await _toggleTask(event.id);
      final tasks = state.tasks
          .map((task) => task.id == updatedTask.id ? updatedTask : task)
          .toList();

      emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
    } on Exception catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }

  Future<void> _onTaskDeleted(
    TaskDeleted event,
    Emitter<TasksState> emit,
  ) async {
    try {
      await _deleteTask(event.id);
      final tasks = state.tasks.where((task) => task.id != event.id).toList();

      emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
    } on Exception catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }
}
