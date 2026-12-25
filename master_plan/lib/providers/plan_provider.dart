import 'package:flutter/widgets.dart';

class PlanProvider<T> extends InheritedNotifier<ValueNotifier<T>> {
  const PlanProvider({
    super.key,
    required super.notifier,
    required super.child,
  });

  static ValueNotifier<T> of<T>(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PlanProvider<T>>()!.notifier!;
}
