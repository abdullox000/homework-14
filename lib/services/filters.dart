import '../models/task.dart';

abstract class TaskFilter {
  List<Task> filter(List<Task> tasks);
}

class CompletedTaskFilter implements TaskFilter {
  @override
  List<Task> filter(List<Task> tasks) =>
      tasks.where((task) => task.isCompleted).toList();
}

class PendingTaskFilter implements TaskFilter {
  @override
  List<Task> filter(List<Task> tasks) =>
      tasks.where((task) => !task.isCompleted).toList();
}
