import 'package:flutter/material.dart';
import '../../models/not.dart';
import '../../l10n/app_localizations.dart';

class NotList extends StatelessWidget {
  final List<Not> notlar;
  final void Function(String id) onDelete;

  const NotList({
    super.key,
    required this.notlar,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListView.builder(
          itemCount: notlar.length,
          itemBuilder: (context, index) {
            final not = notlar[index];
            return Card(
              color: Colors.white.withOpacity(0.9),
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.note, color: Colors.blueAccent),
                title: Text(not.ad),
                subtitle: Text(not.icerik),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => onDelete(not.id),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
