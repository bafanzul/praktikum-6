import 'package:flutter/material.dart';

import 'models/data_layer.dart';
import 'plan_theme.dart';
import 'providers/plan_provider.dart';
import 'views/plan_creator_screen.dart';

void main() => runApp(const MasterPlanApp());

class MasterPlanApp extends StatefulWidget {
  const MasterPlanApp({super.key});

  @override
  State<MasterPlanApp> createState() => _MasterPlanAppState();
}

class _MasterPlanAppState extends State<MasterPlanApp> {
  final _plans = ValueNotifier<List<Plan>>(const []);

  @override
  void dispose() {
    _plans.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlanProvider<List<Plan>>(
    notifier: _plans,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Master Plans Kafi',
      theme: planTheme(),
      home: const PlanCreatorScreen(),
    ),
  );
}
