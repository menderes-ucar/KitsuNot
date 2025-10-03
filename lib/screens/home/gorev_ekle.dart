import 'package:flutter/material.dart';
import '../../models/task.dart';
import '../../repository/gorev_repo.dart';
import '../../bildirim.dart';
import '../../l10n/app_localizations.dart';

final repo = TaskRepository();

class GorevEkle extends StatefulWidget {
  final Function()? onTaskAdded;
  final Task? task;

  const GorevEkle({super.key, this.onTaskAdded, this.task});

  @override
  State<GorevEkle> createState() => _GorevEkleState();
}

class _GorevEkleState extends State<GorevEkle> {
  final TextEditingController taskController = TextEditingController();
  DateTime? secilenTarih;
  TimeOfDay? secilenSaat;
  String? secilenTur;
  String? secilenOnem;

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      taskController.text = widget.task!.ad;
      secilenTur = widget.task!.tur;
      secilenOnem = widget.task!.onem;
      secilenTarih = widget.task!.baslangic;
      if (widget.task!.baslangic != null) {
        secilenSaat = TimeOfDay(
          hour: widget.task!.baslangic!.hour,
          minute: widget.task!.baslangic!.minute,
        );
      }
    }
  }

  void _kaydet() {
    final loc = AppLocalizations.of(context)!;

    if (taskController.text.isEmpty || secilenTur == null || secilenOnem == null) return;

    DateTime? baslangicTarih;
    if (secilenTarih != null) {
      baslangicTarih = DateTime(
        secilenTarih!.year,
        secilenTarih!.month,
        secilenTarih!.day,
        secilenSaat?.hour ?? 0,
        secilenSaat?.minute ?? 0,
      );
    }

    if (widget.task != null) {
      repo.updateTask(Task(
        id: widget.task!.id,
        ad: taskController.text,
        tur: secilenTur!,
        onem: secilenOnem!,
        tamamlandi: widget.task!.tamamlandi,
        saat: baslangicTarih,
        baslangic: baslangicTarih,
        bitis: widget.task!.bitis,
        eklenmeTarihi: widget.task!.eklenmeTarihi,
      ));
    } else {
      final newTask = repo.addTask(
        ad: taskController.text,
        tur: secilenTur!,
        onem: secilenOnem!,
        tamamlandi: false,
        saat: baslangicTarih,
        baslangic: baslangicTarih,
        bitis: null,
        eklenmeTarihi: DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
        ), // normalize edilmiş tarih
      );

      if (baslangicTarih != null) {
        // 🔹 15 dk önce bildirim
        scheduleCustomNotification(
          id: newTask.id.hashCode ^ 1,
          title: loc.reminderTitle,
          body: loc.reminderBody(newTask.ad),
          scheduledTime: baslangicTarih.subtract(const Duration(minutes: 15)),
        );

        // 🔹 Görev süresi doldu bildirimi
        scheduleCustomNotification(
          id: newTask.id.hashCode ^ 2,
          title: loc.expiredTitle,
          body: loc.expiredBody(newTask.ad),
          scheduledTime: baslangicTarih,
        );
      }
    }

    if (widget.onTaskAdded != null) widget.onTaskAdded!();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final turler = {
      'personal': loc.personal,
      'work': loc.work,
      'study': loc.study,
      'shopping': loc.shopping,
      'private': loc.private,
    };

    final onemler = {
      'high': loc.high,
      'medium': loc.medium,
      'low': loc.low,
    };

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(widget.task != null ? loc.editTask : loc.addTask),
        backgroundColor: const Color(0xFF09ADFE),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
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
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                // Görev Adı
                TextField(
                  controller: taskController,
                  decoration: InputDecoration(
                    hintText: loc.enterTaskName,
                    labelText: loc.enterName,
                    prefixIcon: const Icon(Icons.task_alt),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Görev Türü
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DropdownButton<String>(
                    value: secilenTur,
                    hint: Text(loc.chooseTaskType),
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: turler.entries
                        .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                        .toList(),
                    onChanged: (deger) => setState(() => secilenTur = deger),
                  ),
                ),
                const SizedBox(height: 10),

                // Görev Önemi
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DropdownButton<String>(
                    value: secilenOnem,
                    hint: Text(loc.chooseTaskPriority),
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: onemler.entries
                        .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                        .toList(),
                    onChanged: (deger) => setState(() => secilenOnem = deger),
                  ),
                ),
                const SizedBox(height: 10),

                // Tarih Seçimi
                ElevatedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: secilenTarih ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) setState(() => secilenTarih = picked);
                  },
                  icon: const Icon(Icons.calendar_month),
                  label: Text(secilenTarih == null
                      ? loc.chooseDate
                      : "${secilenTarih!.day}/${secilenTarih!.month}/${secilenTarih!.year}"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  ),
                ),
                const SizedBox(height: 10),

                // Saat Seçimi
                ElevatedButton.icon(
                  onPressed: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: secilenSaat ?? TimeOfDay.now(),
                    );
                    if (picked != null) setState(() => secilenSaat = picked);
                  },
                  icon: const Icon(Icons.access_time),
                  label: Text(secilenSaat == null
                      ? loc.chooseTime
                      : "${secilenSaat!.hour}:${secilenSaat!.minute.toString().padLeft(2, '0')}"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  ),
                ),
                const SizedBox(height: 20),

                // Kaydet / Ekle Butonu
                ElevatedButton.icon(
                  onPressed: _kaydet,
                  icon: Icon(widget.task != null ? Icons.save : Icons.add),
                  label: Text(widget.task != null ? loc.saveTask : loc.addTask),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
