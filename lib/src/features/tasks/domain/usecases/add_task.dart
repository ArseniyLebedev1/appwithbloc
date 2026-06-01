import '../entities/task.dart';
import '../repositories/task_repository.dart';

class AddTask {
  const AddTask(this.repository);

  final TaskRepository repository;

  Future<Task> call(String title) => repository.addTask(title);
}
