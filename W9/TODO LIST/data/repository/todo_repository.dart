import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test_smt/%20START%20CODE/TODO%20LIST/data/dto/todo_dto.dart';
import '../../models/todo.dart';
import 'repository_exception.dart';

class TodoRepository {
  static final global = TodoRepository();

  final List<Todo> fakeTodos = [
    Todo(id: '1', title: 'Buy groceries', completed: false),
    Todo(id: '2', title: 'Finish Flutter homework', completed: true),
    Todo(id: '3', title: 'Call the dentist', completed: false),
    Todo(id: '4', title: 'Read 20 pages of a book', completed: true),
    Todo(id: '5', title: 'Go for a 30-minute walk', completed: false),
  ];

  Future<List<Todo>> getTodos() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://w9-test-todo-default-rtdb.asia-southeast1.firebasedatabase.app/todos.json',
        ),
      );

      if (response.statusCode == 200 && response.body != 'null') {
        final String jsonString = response.body;
        final decoded = jsonDecode(jsonString);
        final List<Todo> todos = [];

        if (decoded is List) {
          for (int i = 0; i < decoded.length; i++) {
            if (decoded[i] != null) {
              final json = decoded[i] as Map<String, dynamic>;
              todos.add(TodoDto.fromJson(i.toString(), json));
            }
          }
        } else if (decoded is Map) {
          decoded.forEach((key, value) {
            if (value != null) {
              final json = value as Map<String, dynamic>;
              todos.add(TodoDto.fromJson(key.toString(), json));
            }
          });
        }

        return todos;
      }
    } catch (e) {
      print("Network error details: $e");
      throw RepositoryException("No wifi !");
    }

    return fakeTodos;
  }

  Future<void> updateCompleted(String todoId, bool completed) async {
    try {
      await http.patch(
        Uri.parse(
          'https://w9-test-todo-default-rtdb.asia-southeast1.firebasedatabase.app/todos/$todoId.json',
        ),
        body: json.encode({TodoDto.completed: completed}),
      );
    } catch (e) {
      print("Network error details: $e");
      throw RepositoryException("No wifi !");
    }

    int index = fakeTodos.indexWhere((e) => e.id == todoId);
    if (index != -1) {
      fakeTodos[index] = fakeTodos[index].copyWith(completed);
    }
  }
}
