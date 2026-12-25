import 'package:flutter/material.dart';

import '../models/data_layer.dart';
import '../providers/plan_provider.dart';
import 'plan_screen.dart';

class PlanCreatorScreen extends StatefulWidget {
  const PlanCreatorScreen({super.key});

  @override
  State<PlanCreatorScreen> createState() => _PlanCreatorScreenState();
}

class _PlanCreatorScreenState extends State<PlanCreatorScreen> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = PlanProvider.of<List<Plan>>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Master Plans Kafi')),
      body: Column(
        children: [
          _buildListCreator(notifier),
          Expanded(child: _buildMasterPlans(notifier.value)),
        ],
      ),
    );
  }

  Widget _buildListCreator(ValueNotifier<List<Plan>> notifier) => Padding(
    padding: const EdgeInsets.all(16),
    child: TextField(
      controller: _textController,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _addPlan(notifier),
      decoration: InputDecoration(
        labelText: 'Tambah rencana',
        suffixIcon: IconButton(
          tooltip: 'Simpan rencana',
          onPressed: () => _addPlan(notifier),
          icon: const Icon(Icons.add),
        ),
      ),
    ),
  );

  void _addPlan(ValueNotifier<List<Plan>> notifier) {
    final name = _textController.text.trim();
    if (name.isEmpty) return;

    notifier.value = List.unmodifiable([...notifier.value, Plan.named(name)]);
    _textController.clear();
    FocusScope.of(context).unfocus();
  }

  Widget _buildMasterPlans(List<Plan> plans) {
    if (plans.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.note_alt_outlined, size: 64),
            SizedBox(height: 12),
            Text('Anda belum memiliki rencana.'),
          ],
        ),
      );
    }
    return ListView.builder(
      itemCount: plans.length,
      itemBuilder: (context, index) {
        final plan = plans[index];
        return ListTile(
          leading: const Icon(Icons.note_alt_outlined),
          title: Text(plan.name),
          subtitle: Text(plan.completenessMessage),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push<void>(
            MaterialPageRoute(builder: (_) => PlanScreen(planId: plan.id!)),
          ),
        );
      },
    );
  }
}
