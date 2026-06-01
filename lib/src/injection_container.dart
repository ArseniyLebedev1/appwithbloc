import 'features/tasks/data/datasources/task_local_data_source.dart';
import 'features/tasks/data/repositories/task_repository_impl.dart';
import 'features/tasks/domain/repositories/task_repository.dart';
import 'features/tasks/domain/usecases/add_task.dart';
import 'features/tasks/domain/usecases/delete_task.dart';
import 'features/tasks/domain/usecases/get_tasks.dart';
import 'features/tasks/domain/usecases/toggle_task.dart';

class InjectionContainer {
  const InjectionContainer({
    required this.getTasks,
    required this.addTask,
    required this.toggleTask,
    required this.deleteTask,
  });

  final GetTasks getTasks;
  final AddTask addTask;
  final ToggleTask toggleTask;
  final DeleteTask deleteTask;

  factory InjectionContainer.create() {
    final TaskLocalDataSource localDataSource = InMemoryTaskLocalDataSource();
    final TaskRepository repository = TaskRepositoryImpl(localDataSource);

    return InjectionContainer(
      getTasks: GetTasks(repository),
      addTask: AddTask(repository),
      toggleTask: ToggleTask(repository),
      deleteTask: DeleteTask(repository),
    );
  }
}
