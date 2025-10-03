import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/task.dart';
import '../../repository/gorev_repo.dart';
import '../ayarlar.dart';
import 'gorev_ekle.dart';
import '../../l10n/app_localizations.dart';
import '../istatistik/istatistik_screen.dart';
import '../not/not_page.dart';
import '../takvim/takvim_screen.dart';


final TaskRepository repo = TaskRepository();

class Home extends StatefulWidget {
  final Function(Locale)? setLocale;
  const Home({super.key, this.setLocale});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;
  String? secilenTur;
  Timer? _taskCheckerTimer;

  @override
  void initState() {
    super.initState();
    _startTaskCompletionChecker();
  }

  @override
  void dispose() {
    _taskCheckerTimer?.cancel();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _startTaskCompletionChecker() {
    _taskCheckerTimer = Timer.periodic(const Duration(minutes: 1), (timer) async {
      final tasks = repo.getAllTasks();
      final now = DateTime.now();
      bool updated = false;

      for (var t in tasks) {
        if (!t.tamamlandi && t.baslangic != null && t.baslangic!.isBefore(now)) {
          await repo.updateTask(Task(
            id: t.id,
            ad: t.ad,
            tur: t.tur,
            onem: t.onem,
            tamamlandi: true,
            saat: t.baslangic, // artık doğru DateTime
            baslangic: t.baslangic,
            bitis: t.bitis,
            eklenmeTarihi: t.eklenmeTarihi,
          ));
          updated = true;
        }
      }

      if (updated && mounted) setState(() {});
    });
  }

  Color _getImportanceColor(String onem) {
    switch (onem) {
      case "high":
        return Colors.red;
      case "medium":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  Widget _homeContent(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final turler = {
      'all': loc.all,
      'personal': loc.personal,
      'work': loc.work,
      'study': loc.study,
      'shopping': loc.shopping,
      'private': loc.private,
    };

    final tasks = repo.getAllTasks().where((t) {
      if (secilenTur == null || secilenTur == 'all') return true;
      return t.tur == secilenTur;
    }).toList();

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF09ADFE), Color(0xFF138CE7), Color(0xFF2C13E7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(Icons.filter_alt_rounded, size: 32, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            loc.filter,
            style: const TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 34, top: 10, right: 10),
            child: Row(
              children: [
                DropdownButton<String>(
                  hint: Text(loc.chooseType),
                  value: secilenTur,
                  items: turler.entries
                      .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                      .toList(),
                  onChanged: (yeniDeger) {
                    setState(() {
                      secilenTur = yeniDeger;
                    });
                  },
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => GorevEkle(
                          onTaskAdded: () => setState(() {}),
                        ),
                      ),
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(loc.addNewTask),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: tasks.isEmpty
                  ? Center(
                child: Text(
                  loc.noAnyTaskYet,
                  style: const TextStyle(color: Colors.black54, fontSize: 18),
                ),
              )
                  : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final t = tasks[index];

                  String saatStr = t.baslangic != null
                      ? "${t.baslangic!.day}/${t.baslangic!.month}/${t.baslangic!.year} "
                      "${t.baslangic!.hour}:${t.baslangic!.minute.toString().padLeft(2, '0')}"
                      : loc.noTime;

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Icon(Icons.task, color: _getImportanceColor(t.onem)),
                      title: Text(t.ad), // sadece ad
                      subtitle: Text(turler[t.tur] ?? t.tur), // sadece tür

                      // 🔹 Göreve tıklanınca detay penceresi
                      onTap: () {
                        String saatStr = t.baslangic != null
                            ? "${t.baslangic!.day}/${t.baslangic!.month}/${t.baslangic!.year} "
                            "${t.baslangic!.hour}:${t.baslangic!.minute.toString().padLeft(2, '0')}"
                            : loc.noTime;

                        showDialog(
                          context: context,
                          builder: (ctx) {
                            return AlertDialog(
                              title: Text(t.ad),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${loc.type}: ${turler[t.tur] ?? t.tur}"),
                                  Text("${loc.importance}: ${t.onem}"),
                                  Text("${loc.time}: $saatStr"),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: Text(loc.close),
                                ),
                              ],
                            );
                          },
                        );
                      },

                      // sağ taraf: düzenle / sil / tamamlandı
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () async {
                              await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => GorevEkle(
                                    task: t,
                                    onTaskAdded: () => setState(() {}),
                                  ),
                                ),
                              );
                            },
                          ),
                          Checkbox(
                            value: t.tamamlandi,
                            onChanged: (yeniDeger) {
                              repo.updateTask(Task(
                                id: t.id,
                                ad: t.ad,
                                tur: t.tur,
                                onem: t.onem,
                                tamamlandi: yeniDeger ?? false,
                                saat: t.baslangic,
                                baslangic: t.baslangic,
                                bitis: t.bitis,
                                eklenmeTarihi: t.eklenmeTarihi,
                              ));
                              setState(() {});
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              repo.deleteTask(t.id);
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeContent(context),
      const TakvimScreen(),
      const Istatistik(),
      const NotPage(),
      Ayarlar(setLocale: widget.setLocale),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF312E3A),
        unselectedItemColor: const Color(0xFF390DD9),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home), label: AppLocalizations.of(context)!.home),
          BottomNavigationBarItem(
              icon: const Icon(Icons.calendar_month),
              label: AppLocalizations.of(context)!.calendar),
          BottomNavigationBarItem(
              icon: const Icon(Icons.bar_chart),
              label: AppLocalizations.of(context)!.statistics),
          BottomNavigationBarItem(
              icon: const Icon(Icons.note), label: AppLocalizations.of(context)!.note),
          BottomNavigationBarItem(
              icon: const Icon(Icons.settings),
              label: AppLocalizations.of(context)!.settings),
        ],
      ),
    );
  }
}
