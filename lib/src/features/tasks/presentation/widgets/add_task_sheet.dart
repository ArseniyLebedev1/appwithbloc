import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/tasks_bloc.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Новая задача', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Название',
              hintText: 'Например: оформить README',
            ),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(context),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _submit(context),
            icon: const Icon(Icons.check),
            label: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  void _submit(BuildContext context) {
    context.read<TasksBloc>().add(TaskAdded(_controller.text));
    Navigator.of(context).pop();
  }
}
