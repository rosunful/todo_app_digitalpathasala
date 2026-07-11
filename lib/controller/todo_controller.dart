import 'package:flutter/foundation.dart';
import 'package:internship_project/model/todo_model.dart';
import 'package:internship_project/services/notification_services.dart';

/// Controller handles all the logic for managing todos.
/// Extends ChangeNotifier so the View can listen and rebuild
/// whenever the data changes.
class TodoController extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  List<Todo> get pendingTodos => _todos.where((t) => !t.isDone).toList();

  List<Todo> get completedTodos => _todos.where((t) => t.isDone).toList();

  void addTodo(String title) {
    if (title.trim().isEmpty) return;
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
    );
    _todos.add(todo);
    notifyListeners();
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      _todos[index].isDone = !_todos[index].isDone;
      notifyListeners();
    }
  }

  void editTodo(String id, String newTitle) {
    if (newTitle.trim().isEmpty) return;
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      _todos[index].title = newTitle.trim();
      notifyListeners();
    }
  }

  void deleteTodo(String id) {
    _todos.removeWhere((t) => t.id == id);
    NotificationService.instance.cancelReminder(id);
    notifyListeners();
  }

  /// Sets (or clears, if [dateTime] is null) a reminder for a todo and
  /// schedules/cancels the underlying local notification accordingly.
  Future<void> setReminder(String id, DateTime? dateTime) async {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final todo = _todos[index];
    todo.dueDateTime = dateTime;
    notifyListeners();

    if (dateTime == null) {
      await NotificationService.instance.cancelReminder(id);
    } else {
      await NotificationService.instance.scheduleTodoReminder(
        todoId: id,
        title: todo.title,
        dateTime: dateTime,
      );
    }
  }
}



// import 'package:flutter/foundation.dart';
// import 'package:internship_project/model/todo_model.dart';

// class TodoController extends ChangeNotifier {
//   final List<Todo> _todos = [];

//   List<Todo> get todos => List.unmodifiable(_todos);

//   List<Todo> get pendingTodos => _todos.where((t) => !t.isDone).toList();

//   List<Todo> get completedTodos => _todos.where((t) => t.isDone).toList();

//   void addTodo(String title) {
//     if (title.trim().isEmpty) return;
//     final todo = Todo(
//       id: DateTime.now().microsecondsSinceEpoch.toString(),
//       title: title.trim(),
//     );
//     _todos.add(todo);
//     notifyListeners();
//   }

//   void toggleTodo(String id) {
//     final index = _todos.indexWhere((t) => t.id == id);
//     if (index != -1) {
//       _todos[index].isDone = !_todos[index].isDone;
//       notifyListeners();
//     }
//   }

//   void editTodo(String id, String newTitle) {
//     if (newTitle.trim().isEmpty) return;
//     final index = _todos.indexWhere((t) => t.id == id);
//     if (index != -1) {
//       _todos[index].title = newTitle.trim();
//       notifyListeners();
//     }
//   }

//   void deleteTodo(String id) {
//     _todos.removeWhere((t) => t.id == id);
//     notifyListeners();
//   }
// }