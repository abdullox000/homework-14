import '../models/task.dart';
import '../repo/task_repository.dart';

class TaskController {
  final TaskRepository repository;
  TaskController(this.repository);

  Future<List<Task>> getAllTasks() => repository.getTasks();

  Future<void> addTask(String title) async {
    final task = Task(id: DateTime.now().millisecondsSinceEpoch, title: title);
    await repository.addTask(task);
  }

  Future<void> toggleTask(Task task) async {
    final updated = task.copyWith(isCompleted: !task.isCompleted);
    await repository.updateTask(updated);
  }
}
