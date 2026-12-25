import 'package:flutter/material.dart';

import '../models/data_layer.dart';
import '../providers/plan_provider.dart';
import 'plan_editor.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key, required this.planId});

  final Object planId;

  @override
  Widget build(BuildContext context) {
    final notifier = PlanProvider.of<List<Plan>>(context);
    final plan = notifier.value.firstWhere((plan) => plan.id == planId);

    return PlanEditor(
      title: plan.name,
      plan: plan,
      showProgress: true,
      onUpdate: (update) {
        notifier.value = List.unmodifiable([
          for (final current in notifier.value)
            if (current.id == planId) update(current) else current,
        ]);
      },
    );
  }
}
