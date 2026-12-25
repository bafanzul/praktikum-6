class Task {
  const Task({this.description = '', this.complete = false});

  final String description;
  final bool complete;

  Task copyWith({String? description, bool? complete}) => Task(
    description: description ?? this.description,
    complete: complete ?? this.complete,
  );
}
