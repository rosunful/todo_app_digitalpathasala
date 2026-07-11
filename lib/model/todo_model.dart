class Todo {
  final String id;
  String title;
  bool isDone;
  DateTime? dueDateTime;

  Todo({
    required this.id,
    required this.title,
    this.isDone = false,
    this.dueDateTime,
  });
}


// class Todo {
//   final String id;
//   String title;
//   bool isDone;

//   Todo({
//     required this.id,
//     required this.title,
//     this.isDone = false,
//   });
// }