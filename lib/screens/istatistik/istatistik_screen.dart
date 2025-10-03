import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../models/task.dart';
import '../../repository/gorev_repo.dart';
import 'istatistik_cards.dart';
import 'istatistik_chart.dart';
import 'istatistik_helper.dart';

final TaskRepository repo = TaskRepository();

class Istatistik extends StatefulWidget {
  const Istatistik({super.key});

  @override
  State<Istatistik> createState() => _IstatistikState();
}

class _IstatistikState extends State<Istatistik> {
  late Box tasksBox;

  @override
  void initState() {
    super.initState();
    tasksBox = Hive.box('tasksBox');
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final son7gun = IstatistikHelper.son7Gun();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF09ADFE), Color(0xFF138CE7), Color(0xFF2C13E7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ValueListenableBuilder(
          valueListenable: tasksBox.listenable(),
          builder: (context, Box box, _) {
            final tasks = box.values
                .map((e) => Task.fromMap(Map<String, dynamic>.from(e)))
                .toList();
            final toplam = tasks.length;
            final tamamlanan = tasks.where((t) => t.tamamlandi).length;
            final bekleyen = toplam - tamamlanan;
            final oran =
            toplam > 0 ? ((tamamlanan / toplam) * 100).toStringAsFixed(0) : "0";

            final kartIsimleri = [
              loc.totalTasks,
              loc.completed,
              loc.pending,
              loc.completionRate
            ];
            final kartIcerikleri = [
              toplam.toString(),
              tamamlanan.toString(),
              bekleyen.toString(),
              "%$oran"
            ];

            final gorevSayilari = IstatistikHelper.gorevler(tasks);

            final gunIsimleri = {
              1: loc.mondayShort,
              2: loc.tuesdayShort,
              3: loc.wednesdayShort,
              4: loc.thursdayShort,
              5: loc.fridayShort,
              6: loc.saturdayShort,
              7: loc.sundayShort,
            };

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  IstatistikCards(isimler: kartIsimleri, icerikler: kartIcerikleri),
                  const SizedBox(height: 32),
                  IstatistikChart(
                      gorevSayilari: gorevSayilari,
                      son7gun: son7gun,
                      gunIsimleri: gunIsimleri),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
