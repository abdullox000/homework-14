import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';
import 'task_repository.dart';

class RemoteTaskRepository implements TaskRepository {
  final String baseUrl = "https://jsonplaceholder.typicode.com/todos";

  @override
  Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load tasks: ${response.statusCode}");
    }
  }

  @override
  Future<void> addTask(Task task) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to add task");
    }
  }

  @override
  Future<void> updateTask(Task task) async {
    final response = await http.put(
      Uri.parse("$baseUrl/${task.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update task");
    }
  }
}
