import 'package:flutter/material.dart';

import 'models/data_layer.dart';
import 'plan_theme.dart';
import 'views/plan_editor.dart';

void main() => runApp(const ModelViewApp());

class ModelViewApp extends StatelessWidget {
  const ModelViewApp({super.key, this.manageScrollFocus = true});

  final bool manageScrollFocus;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: planTheme(),
    home: PlanScreen(manageScrollFocus: manageScrollFocus),
  );
}

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key, required this.manageScrollFocus});

  final bool manageScrollFocus;

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  Plan plan = const Plan();

  @override
  Widget build(BuildContext context) => PlanEditor(
    title: 'Master Plan Kafi',
    plan: plan,
    manageScrollFocus: widget.manageScrollFocus,
    onUpdate: (update) => setState(() => plan = update(plan)),
  );
}
