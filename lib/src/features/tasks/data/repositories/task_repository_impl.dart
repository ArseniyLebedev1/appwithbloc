import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl(this.localDataSource);

  final TaskLocalDataSource localDataSource;

  @override
  Future<List<Task>> getTasks() => localDataSource.getTasks();

  @override
  Future<Task> addTask(String title) => localDataSource.addTask(title);

  @override
  Future<Task> toggleTask(String id) => localDataSource.toggleTask(id);

  @override
  Future<void> deleteTask(String id) => localDataSource.deleteTask(id);
}
