import 'package:flutter/material.dart';

import '../models/data_layer.dart';

class PlanEditor extends StatefulWidget {
  const PlanEditor({
    super.key,
    required this.title,
    required this.plan,
    required this.onUpdate,
    this.showProgress = false,
    this.manageScrollFocus = true,
  });

  final String title;
  final Plan plan;
  final ValueChanged<Plan Function(Plan)> onUpdate;
  final bool showProgress;
  final bool manageScrollFocus;

  @override
  State<PlanEditor> createState() => _PlanEditorState();
}

class _PlanEditorState extends State<PlanEditor> {
  ScrollController? _scrollController;

  @override
  void initState() {
    super.initState();
    if (widget.manageScrollFocus) {
      _scrollController = ScrollController()..addListener(_dismissKeyboard);
    }
  }

  void _dismissKeyboard() => FocusScope.of(context).unfocus();

  @override
  void dispose() {
    _scrollController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: Column(
      children: [
        Expanded(child: _buildList()),
        if (widget.showProgress)
          SafeArea(
            minimum: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Text(widget.plan.completenessMessage),
          ),
      ],
    ),
    floatingActionButton: _buildAddTaskButton(),
    floatingActionButtonLocation: widget.showProgress
        ? FloatingActionButtonLocation.endTop
        : FloatingActionButtonLocation.endFloat,
  );

  Widget _buildAddTaskButton() => FloatingActionButton(
    tooltip: 'Tambah tugas',
    onPressed: () => widget.onUpdate((plan) => plan.addTask()),
    child: const Icon(Icons.add),
  );

  Widget _buildList() => ListView.builder(
    controller: _scrollController,
    keyboardDismissBehavior:
        widget.manageScrollFocus &&
            Theme.of(context).platform == TargetPlatform.iOS
        ? ScrollViewKeyboardDismissBehavior.onDrag
        : ScrollViewKeyboardDismissBehavior.manual,
    padding: widget.showProgress
        ? const EdgeInsets.fromLTRB(8, 42, 12, 16)
        : const EdgeInsets.fromLTRB(8, 12, 12, 88),
    itemCount: widget.plan.tasks.length,
    itemBuilder: (context, index) =>
        _buildTaskTile(widget.plan.tasks[index], index),
  );

  Widget _buildTaskTile(Task task, int index) => ListTile(
    leading: Checkbox(
      semanticLabel: 'Tugas ${index + 1} selesai',
      value: task.complete,
      onChanged: (checked) => widget.onUpdate(
        (plan) => plan.updateTask(
          index,
          (current) => current.copyWith(complete: checked ?? false),
        ),
      ),
    ),
    title: TextFormField(
      initialValue: task.description,
      decoration: InputDecoration(hintText: 'Tulis tugas ${index + 1}'),
      onChanged: (text) => widget.onUpdate(
        (plan) => plan.updateTask(
          index,
          (current) => current.copyWith(description: text),
        ),
      ),
    ),
  );
}
