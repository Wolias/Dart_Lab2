class Todo {
  static int _counter = 0;

  int id;
  String title;
  bool isDone;

  Todo({required this.title})
      : id = ++_counter,
        isDone = false;

  void complete() {
    isDone = true;
  }

  @override
  String toString() {
    String status = isDone ? '[x]' : '[ ]';
    return '$status $id. $title';
  }
}