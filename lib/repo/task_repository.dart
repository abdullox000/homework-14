import '../models/task.dart';

abstract class ReadOnlyTaskRepository {
  Future<List<Task>> getTasks();
}

abstract class WriteOnlyTaskRepository {
  Future<void> addTask(Task task);
  Future<void> updateTask(Task task); 
}

abstract class TaskRepository
    implements ReadOnlyTaskRepository, WriteOnlyTaskRepository {}
