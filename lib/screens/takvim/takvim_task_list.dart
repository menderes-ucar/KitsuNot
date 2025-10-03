import 'package:flutter/material.dart';
import '../../models/task.dart';
import 'takvim_helper.dart';
import '../../l10n/app_localizations.dart';

class TakvimTaskList extends StatelessWidget {
  final List<Task> tasks;
  final VoidCallback onRefresh;

  const TakvimTaskList({super.key, required this.tasks, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    if (tasks.isEmpty) {
      return Center(
        child: Text(
          loc.noTasksToday,
          style: const TextStyle(color: Colors.black54, fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final t = tasks[index];
        final baslangicStr = t.baslangic != null
            ? "${t.baslangic!.day}/${t.baslangic!.month}/${t.baslangic!.year}"
            : "-";
        final bitisStr = t.bitis != null
            ? "${t.bitis!.day}/${t.bitis!.month}/${t.bitis!.year}"
            : "-";

        return Card(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Icon(Icons.task, color: getImportanceColor(t.onem)),
            title: Text(t.ad),
            subtitle: Text(
                "${t.tur} | ${loc.importance}: ${getImportanceText(context, t.onem)}\n$baslangicStr - $bitisStr"),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onRefresh,
            ),
          ),
        );
      },
    );
  }
}
