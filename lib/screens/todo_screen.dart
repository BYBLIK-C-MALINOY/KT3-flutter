
import 'package:flutter/material.dart';
import '../models/todo.dart';

enum Filter { all, completed, active }
enum SortType { date, priority }

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Todo> _todos = [];
  Filter _currentFilter = Filter.all;
  SortType _currentSort = SortType.date;

  void _addTodo(String title, int priority) {
    setState(() {
      _todos.add(Todo(
        title: title,
        createdAt: DateTime.now(),
        priority: priority,
      ));
    });
  }

  void _deleteTodo(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Удалить задачу?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Отмена"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _todos.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Удалить"),
          ),
        ],
      ),
    );
  }

  void _toggleComplete(int index) {
    setState(() {
      _todos[index].isCompleted = !_todos[index].isCompleted;
    });
  }

  List<Todo> _getFilteredAndSortedTodos() {
    List<Todo> filtered = _todos;

    if (_currentFilter == Filter.completed) {
      filtered = filtered.where((t) => t.isCompleted).toList();
    } else if (_currentFilter == Filter.active) {
      filtered = filtered.where((t) => !t.isCompleted).toList();
    }

    if (_currentSort == SortType.date) {
      filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else {
      filtered.sort((a, b) => b.priority.compareTo(a.priority));
    }

    return filtered;
  }

  void _showAddDialog() {
    final TextEditingController controller = TextEditingController();
    int priority = 0;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Новая задача"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Введите задачу"),
            ),
            const SizedBox(height: 10),
            DropdownButton<int>(
              value: priority,
              items: const [
                DropdownMenuItem(value: 0, child: Text("Низкий приоритет")),
                DropdownMenuItem(value: 1, child: Text("Средний приоритет")),
                DropdownMenuItem(value: 2, child: Text("Высокий приоритет")),
              ],
              onChanged: (value) {
                priority = value ?? 0;
              },
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Отмена"),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                _addTodo(controller.text, priority);
              }
              Navigator.pop(context);
            },
            child: const Text("Добавить"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final todos = _getFilteredAndSortedTodos();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Список дел"),
        actions: [
          PopupMenuButton<Filter>(
            onSelected: (value) => setState(() => _currentFilter = value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: Filter.all, child: Text("Все")),
              PopupMenuItem(value: Filter.completed, child: Text("Выполненные")),
              PopupMenuItem(value: Filter.active, child: Text("Невыполненные")),
            ],
          ),
          PopupMenuButton<SortType>(
            onSelected: (value) => setState(() => _currentSort = value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: SortType.date, child: Text("По дате")),
              PopupMenuItem(value: SortType.priority, child: Text("По приоритету")),
            ],
          ),
        ],
      ),
      body: todos.isEmpty
          ? const Center(child: Text("Нет задач"))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) => _toggleComplete(_todos.indexOf(todo)),
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text("Приоритет: ${todo.priority}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () =>
                          _deleteTodo(_todos.indexOf(todo)),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
