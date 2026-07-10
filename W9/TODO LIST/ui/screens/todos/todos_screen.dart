import 'package:flutter/material.dart';
import 'package:test_smt/%20START%20CODE/TODO%20LIST/data/repository/todo_repository.dart';
import 'package:test_smt/%20START%20CODE/TODO%20LIST/models/todo.dart';
import 'todo_card.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => TodoScreenState();
}

class TodoScreenState extends State<TodoScreen> {
  final repo = TodoRepository();
  List<Todo>? displayItems;
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });
    try {
      final items = await repo.getTodos();
      setState(() {
        displayItems = items;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  void toggleTodo(Todo targetTodo) {
    if (displayItems == null) return;

    setState(() {
      displayItems = displayItems!.map((item) {
        if (item.id == targetTodo.id) {
          return Todo(
            id: item.id,
            title: item.title,
            completed: !item.completed,
          );
        }
        return item;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: const Text('Exercise 2'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (hasError || displayItems == null) {
      return Center(
        child: ElevatedButton(onPressed: fetchData, child: const Text('Retry')),
      );
    }

    if (displayItems!.isEmpty) {
      return const Center(child: Text('No items to display.'));
    }

    return ListView.builder(
      itemCount: displayItems!.length,
      itemBuilder: (context, index) {
        final item = displayItems![index];
        return TodoCard(todo: item, onTap: toggleTodo);
      },
    );
  }
}
