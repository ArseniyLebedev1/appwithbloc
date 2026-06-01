import '../../../../core/failures/failure.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getTasks();

  Future<TaskModel> addTask(String title);

  Future<TaskModel> toggleTask(String id);

  Future<void> deleteTask(String id);
}

class InMemoryTaskLocalDataSource implements TaskLocalDataSource {
  InMemoryTaskLocalDataSource()
    : _tasks = [
        TaskModel(
          id: '1',
          title: 'Разложить проект по слоям clean architecture',
          isCompleted: true,
          createdAt: DateTime(2026, 6, 1, 9),
        ),
        TaskModel(
          id: '2',
          title: 'Подключить Bloc для управления состоянием',
          isCompleted: true,
          createdAt: DateTime(2026, 6, 1, 9, 10),
        ),
        TaskModel(
          id: '3',
          title: 'Добавить свою задачу и проверить UI',
          isCompleted: false,
          createdAt: DateTime(2026, 6, 1, 9, 20),
        ),
      ];

  final List<TaskModel> _tasks;

  @override
  Future<List<TaskModel>> getTasks() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List<TaskModel>.unmodifiable(_tasks);
  }

  @override
  Future<TaskModel> addTask(String title) async {
    final trimmedTitle = title.trim();

    if (trimmedTitle.isEmpty) {
      throw const Failure('Введите название задачи');
    }

    final task = TaskModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmedTitle,
      isCompleted: false,
      createdAt: DateTime.now(),
    );

    _tasks.insert(0, task);
    return task;
  }

  @override
  Future<TaskModel> toggleTask(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);

    if (index == -1) {
      throw const Failure('Задача не найдена');
    }

    final updatedTask = TaskModel.fromEntity(
      _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted),
    );
    _tasks[index] = updatedTask;

    return updatedTask;
  }

  @override
  Future<void> deleteTask(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);

    if (index == -1) {
      throw const Failure('Задача не найдена');
    }

    _tasks.removeAt(index);
  }
}
