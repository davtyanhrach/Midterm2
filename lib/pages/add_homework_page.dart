import 'package:flutter/material.dart';
import '../app.dart';
import '../bloc/homework_bloc.dart';
import '../models/homework.dart';

class AddHomeworkPage extends StatefulWidget {
  const AddHomeworkPage({super.key});
  @override
  State<AddHomeworkPage> createState() => _AddHomeworkPageState();
}

class _AddHomeworkPageState extends State<AddHomeworkPage> {
  final _subjectCtrl = TextEditingController();
  final _titleCtrl = TextEditingController();
  DateTime? _dueDate;

  @override
  void dispose() {
    _subjectCtrl.dispose();
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  void _save() {
    final subject = _subjectCtrl.text.trim();
    final title = _titleCtrl.text.trim();
    final due = _dueDate ?? DateTime.now();

    final hw = Homework(
      subject: subject.isEmpty ? 'General' : subject,
      title: title.isEmpty ? 'Untitled' : title,
      dueDate: due,
    );

    // Update state via BLoC
    HomeworkProvider.of(context).eventSink.add(AddHomeworkEvent(hw));

    // Navigate back to home via Router state (Navigation 2.0)
    final router = RouterProvider.of(context);
    router.goHome();
  }

  @override
  Widget build(BuildContext context) {
    final d = _dueDate;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Homework')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _subjectCtrl,
              decoration: const InputDecoration(
                labelText: 'Subject name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Homework title / description',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.date_range),
                    label: Text(
                      d == null
                          ? 'Pick Due Date'
                          : '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}',
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: const Text('Save'),
              ),
            )
          ],
        ),
      ),
    );
  }
}

