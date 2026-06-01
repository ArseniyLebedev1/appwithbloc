import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ToggleTask {
  const ToggleTask(this.repository);

  final TaskRepository repository;

  Future<Task> call(String id) => repository.toggleTask(id);
}
