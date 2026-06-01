part of 'tasks_bloc.dart';

sealed class TasksEvent extends Equatable {
  const TasksEvent();

  @override
  List<Object?> get props => [];
}

final class TasksStarted extends TasksEvent {
  const TasksStarted();
}

final class TaskAdded extends TasksEvent {
  const TaskAdded(this.title);

  final String title;

  @override
  List<Object?> get props => [title];
}

final class TaskToggled extends TasksEvent {
  const TaskToggled(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class TaskDeleted extends TasksEvent {
  const TaskDeleted(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
