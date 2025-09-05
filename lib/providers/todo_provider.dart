import 'package:flutter/foundation.dart';
import '../models/todo.dart';

class TodoProvider with ChangeNotifier {
  final List<Todo> _items = [];

  List<Todo> get items => _items;

  void addTodo(String title) {
    if (title.trim().isEmpty) return;
    _items.add(
      Todo(
        id: DateTime.now().toString(),
        title: title,
      ),
    );
    notifyListeners();
  }

  void toggleTodoStatus(String id) {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx != -1) {
      _items[idx].isDone = !_items[idx].isDone;
      notifyListeners();
    }
  }
}
