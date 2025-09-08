import 'package:flutter/material.dart';
import 'core/controller.dart';
import 'repo/remote_task_repository.dart';
import 'models/task.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TaskScreen(),
    );
  }
}

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});
  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  late final TaskController controller;
  List<Task> taskList = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    controller = TaskController(RemoteTaskRepository());
    controller
        .getAllTasks()
        .then((tasks) {
          setState(() {
            taskList = tasks;
            _loading = false;
          });
        })
        .catchError((e) {
          setState(() {
            _error = e.toString();
            _loading = false;
          });
        });
  }

  Future<void> _toggleTask(Task task) async {
    final updated = task.copyWith(isCompleted: !task.isCompleted);

    try {
      await controller.toggleTask(task);

      setState(() {
        final i = taskList.indexWhere((t) => t.id == task.id);
        if (i != -1) taskList[i] = updated;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Update xato: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("To-Do List")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : (_error != null
                ? Center(child: Text(_error!))
                : (taskList.isEmpty
                      ? const Center(child: Text("No tasks available"))
                      : ListView.builder(
                          padding: const EdgeInsets.all(10),
                          itemCount: taskList.length,
                          itemBuilder: (context, index) {
                            final task = taskList[index];
                            return GestureDetector(
                              onTap: () => _toggleTask(task),
                              child: Container(
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: task.isCompleted
                                      ? Colors.green[50]
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: task.isCompleted
                                              ? Colors.green
                                              : Colors.grey,
                                          width: 2,
                                        ),
                                      ),
                                      child: task.isCompleted
                                          ? const Icon(
                                              Icons.check,
                                              size: 16,
                                              color: Colors.green,
                                            )
                                          : null,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        task.title,
                                        style: TextStyle(
                                          fontSize: 16,
                                          decoration: task.isCompleted
                                              ? TextDecoration.lineThrough
                                              : TextDecoration.none,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ))),
    );
  }
}
