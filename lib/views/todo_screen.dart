import 'package:flutter/material.dart';
import 'package:internship_project/controller/todo_controller.dart';
import 'package:internship_project/widgets/todo_title.dart';


class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  // The View owns an instance of the Controller.
  final TodoController _controller = TodoController();
  final TextEditingController _inputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Rebuild the View whenever the Controller's data changes.
    _controller.addListener(_onControllerChanged);
  }

  void _onControllerChanged() => setState(() {});

  void _addTodo() {
    _controller.addTodo(_inputController.text);
    _inputController.clear();
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todos = _controller.todos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Todo (MVC)'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: const InputDecoration(
                      hintText: 'Add a new todo...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTodo,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: todos.isEmpty
                ? const Center(
                    child: Text(
                      'No todos yet. Add one above!',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return TodoTile(
                        todo: todo,
                        onToggle: () => _controller.toggleTodo(todo.id),
                        onDelete: () => _controller.deleteTodo(todo.id),
                        onEdit: (newTitle) =>
                            _controller.editTodo(todo.id, newTitle),
                        onSetReminder: (dateTime) =>
                            _controller.setReminder(todo.id, dateTime),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}










// import 'package:flutter/material.dart';
// import 'package:internship_project/controller/todo_controller.dart';
// import 'package:internship_project/widgets/todo_title.dart';


// class TodoScreen extends StatefulWidget {
//   const TodoScreen({super.key});

//   @override
//   State<TodoScreen> createState() => _TodoScreenState();
// }

// class _TodoScreenState extends State<TodoScreen> {
//   final TodoController _controller = TodoController();
//   final TextEditingController _inputController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     // Rebuild the View whenever the Controller's data changes.
//     _controller.addListener(_onControllerChanged);
//   }

//   void _onControllerChanged() => setState(() {});

//   void _addTodo() {
//     _controller.addTodo(_inputController.text);
//     _inputController.clear();
//   }

//   @override
//   void dispose() {
//     _controller.removeListener(_onControllerChanged);
//     _controller.dispose();
//     _inputController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final todos = _controller.todos;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Simple Todo (MVC)'),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _inputController,
//                     decoration: const InputDecoration(
//                       hintText: 'Add a new todo...',
//                       border: OutlineInputBorder(),
//                     ),
//                     onSubmitted: (_) => _addTodo(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 ElevatedButton(
//                   onPressed: _addTodo,
//                   child: const Icon(Icons.add),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: todos.isEmpty
//                 ? const Center(
//                     child: Text(
//                       'No todos yet. Add one above!',
//                       style: TextStyle(color: Colors.grey),
//                     ),
//                   )
//                 : ListView.builder(
//                     itemCount: todos.length,
//                     itemBuilder: (context, index) {
//                       final todo = todos[index];
//                       return TodoTile(
//                         todo: todo,
//                         onToggle: () => _controller.toggleTodo(todo.id),
//                         onDelete: () => _controller.deleteTodo(todo.id),
//                         onEdit: (newTitle) =>
//                             _controller.editTodo(todo.id, newTitle),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }