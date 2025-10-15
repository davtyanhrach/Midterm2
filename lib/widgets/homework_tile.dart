import 'package:flutter/material.dart';
import '../models/homework.dart';

class HomeworkTile extends StatelessWidget {
  final Homework hw;
  final VoidCallback onToggle;

  const HomeworkTile({super.key, required this.hw, required this.onToggle});

  String _fmt(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Material(
      color: hw.isCompleted
          ? Theme.of(context).colorScheme.surfaceVariant
          : Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Theme.of(context).dividerColor),
        ),
        leading: Icon(hw.isCompleted ? Icons.check_circle : Icons.circle_outlined),
        title: Text(
          hw.title,
          style: TextStyle(
            decoration: hw.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text('${hw.subject} • Due ${_fmt(hw.dueDate)}'),
        trailing: Checkbox(value: hw.isCompleted, onChanged: (_) => onToggle()),
        onTap: onToggle,
      ),
    );
  }
}