import 'task.dart';

class Plan {
  const Plan({this.name = '', this.tasks = const []}) : id = null;

  Plan.named(this.name) : id = Object(), tasks = const [];

  const Plan._(this.id, this.name, this.tasks);

  final Object? id;
  final String name;
  final List<Task> tasks;

  int get completedCount => tasks.where((task) => task.complete).length;

  String get completenessMessage =>
      '$completedCount dari ${tasks.length} tugas selesai';

  Plan addTask() =>
      Plan._(id, name, List.unmodifiable([...tasks, const Task()]));

  Plan updateTask(int index, Task Function(Task) update) {
    final updated = [...tasks];
    updated[index] = update(updated[index]);
    return Plan._(id, name, List.unmodifiable(updated));
  }
}
