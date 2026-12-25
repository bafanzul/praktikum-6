import 'package:flutter_riverpod/flutter_riverpod.dart';

class Todo {
  const Todo(this.title, {this.done = false});

  final String title;
  final bool done;

  Todo copyWith({String? title, bool? done}) =>
      Todo(title ?? this.title, done: done ?? this.done);
}

class TodoListNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => const [];

  void add(String title) {
    final text = title.trim();
    if (text.isEmpty) return;
    state = List.unmodifiable([...state, Todo(text)]);
  }

  void toggle(int index) {
    final todos = [...state];
    todos[index] = todos[index].copyWith(done: !todos[index].done);
    state = List.unmodifiable(todos);
  }

  void remove(int index) {
    final todos = [...state]..removeAt(index);
    state = List.unmodifiable(todos);
  }
}

final NotifierProvider<TodoListNotifier, List<Todo>> todoListProvider =
    NotifierProvider(TodoListNotifier.new);
