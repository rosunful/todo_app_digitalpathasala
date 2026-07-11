import 'package:flutter/material.dart';
import 'package:internship_project/model/todo_model.dart';
import 'package:intl/intl.dart';


class TodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final void Function(String newTitle) onEdit;
  final void Function(DateTime? dateTime) onSetReminder;

  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
    required this.onSetReminder,
  });

  void _showEditDialog(BuildContext context) {
    final controller = TextEditingController(text: todo.title);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Todo'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Todo title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              onEdit(controller.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDateTime(BuildContext context) async {
    final now = DateTime.now();
    final initialDate = todo.dueDateTime ?? now;

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate.isBefore(now) ? now : initialDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null) return;
    if (!context.mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialDate),
    );
    if (time == null) return;

    final combined = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    onSetReminder(combined);
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(todo.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Colors.redAccent,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => onDelete(),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          leading: Checkbox(
            value: todo.isDone,
            onChanged: (_) => onToggle(),
          ),
          title: Text(
            todo.title,
            style: TextStyle(
              decoration: todo.isDone ? TextDecoration.lineThrough : null,
              color: todo.isDone ? Colors.grey : null,
            ),
          ),
          subtitle: todo.dueDateTime != null
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.alarm, size: 14, color: Colors.teal),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('MMM d, h:mm a').format(todo.dueDateTime!),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                )
              : null,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(
                  todo.dueDateTime != null
                      ? Icons.alarm_on
                      : Icons.alarm_add_outlined,
                  size: 20,
                ),
                tooltip: todo.dueDateTime != null
                    ? 'Change reminder'
                    : 'Set reminder',
                onPressed: () => _pickDateTime(context),
              ),
              if (todo.dueDateTime != null)
                IconButton(
                  icon: const Icon(Icons.alarm_off, size: 20),
                  tooltip: 'Clear reminder',
                  onPressed: () => onSetReminder(null),
                ),
              IconButton(
                icon: const Icon(Icons.edit, size: 20),
                onPressed: () => _showEditDialog(context),
              ),
            ],
          ),
          onTap: onToggle,
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:internship_project/model/todo_model.dart';


// class TodoTile extends StatelessWidget {
//   final Todo todo;
//   final VoidCallback onToggle;
//   final VoidCallback onDelete;
//   final void Function(String newTitle) onEdit;

//   const TodoTile({
//     super.key,
//     required this.todo,
//     required this.onToggle,
//     required this.onDelete,
//     required this.onEdit,
//   });

//   void _showEditDialog(BuildContext context) {
//     final controller = TextEditingController(text: todo.title);
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Edit Todo'),
//         content: TextField(
//           controller: controller,
//           autofocus: true,
//           decoration: const InputDecoration(hintText: 'Todo title'),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(ctx),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               onEdit(controller.text);
//               Navigator.pop(ctx);
//             },
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dismissible(
//       key: ValueKey(todo.id),
//       direction: DismissDirection.endToStart,
//       background: Container(
//         alignment: Alignment.centerRight,
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         color: Colors.redAccent,
//         child: const Icon(Icons.delete, color: Colors.white),
//       ),
//       onDismissed: (_) => onDelete(),
//       child: Card(
//         margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         child: ListTile(
//           leading: Checkbox(
//             value: todo.isDone,
//             onChanged: (_) => onToggle(),
//           ),
//           title: Text(
//             todo.title,
//             style: TextStyle(
//               decoration: todo.isDone ? TextDecoration.lineThrough : null,
//               color: todo.isDone ? Colors.grey : null,
//             ),
//           ),
//           trailing: IconButton(
//             icon: const Icon(Icons.edit, size: 20),
//             onPressed: () => _showEditDialog(context),
//           ),
//           onTap: onToggle,
//         ),
//       ),
//     );
//   }
// }