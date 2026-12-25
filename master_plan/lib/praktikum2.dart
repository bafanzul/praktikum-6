import 'package:flutter/material.dart';

import 'models/data_layer.dart';
import 'plan_theme.dart';
import 'providers/plan_provider.dart';
import 'views/plan_editor.dart';

void main() => runApp(const InheritedPlanApp());

class InheritedPlanApp extends StatefulWidget {
  const InheritedPlanApp({super.key});

  @override
  State<InheritedPlanApp> createState() => _InheritedPlanAppState();
}

class _InheritedPlanAppState extends State<InheritedPlanApp> {
  final _plan = ValueNotifier<Plan>(const Plan());

  @override
  void dispose() {
    _plan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: planTheme(),
    home: PlanProvider<Plan>(notifier: _plan, child: const PlanScreen()),
  );
}

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = PlanProvider.of<Plan>(context);
    return PlanEditor(
      title: 'Master Plan',
      plan: notifier.value,
      showProgress: true,
      onUpdate: (update) => notifier.value = update(notifier.value),
    );
  }
}
