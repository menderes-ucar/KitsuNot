import 'package:flutter/material.dart';
import '../../repository/note_repo.dart';
import '../../l10n/app_localizations.dart';
import 'not_input.dart';
import 'not_list.dart';

class NotPage extends StatefulWidget {
  const NotPage({super.key});

  @override
  State<NotPage> createState() => _NotPageState();
}

class _NotPageState extends State<NotPage> {
  final NoteRepository repo = NoteRepository();
  final TextEditingController ad = TextEditingController();
  final TextEditingController icerik = TextEditingController();

  @override
  void dispose() {
    ad.dispose();
    icerik.dispose();
    super.dispose();
  }

  void _ekle() {
    if (ad.text.isEmpty || icerik.text.isEmpty) return;
    repo.addNot(ad: ad.text, icerik: icerik.text);
    ad.clear();
    icerik.clear();
    setState(() {});
  }

  void _sil(String id) {
    repo.deleteNot(id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final notlar = repo.getAllNot();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF09ADFE), Color(0xFF138CE7), Color(0xFF2C13E7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  NotInput(ad: ad, icerik: icerik, onAdd: _ekle),
                  NotList(notlar: notlar, onDelete: _sil),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
