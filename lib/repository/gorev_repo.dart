// gorev_repo.dart
import 'dart:math';
import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskRepository {
  static final TaskRepository _instance = TaskRepository._internal();
  factory TaskRepository() => _instance;
  TaskRepository._internal();

  // NOT: Box'lar main.dart'ta openBox ile açılmalı
  final Box _box = Hive.box('tasksBox'); // veya sizin projede kullandığınız isim (tasksBox / taskBox)

  String _generateId() => Random().nextInt(1000000).toString();

  // Ekleme (eklenmeTarihi opsiyonel hale getirildi)
  Task addTask({
    required String ad,
    required String tur,
    required String onem,
    required bool tamamlandi,
    DateTime? saat,
    DateTime? baslangic,
    DateTime? bitis,
    DateTime? eklenmeTarihi, // <-- yeni, opsiyonel param
  }) {
    // Eğer çağıran eklenmeTarihi vermediyse, bugünün tarihini saat=00:00 olarak ata (normalize)
    final DateTime normalizedEklenme = eklenmeTarihi ??
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    final task = Task(
      id: _generateId(),
      ad: ad,
      tur: tur,
      onem: onem,
      tamamlandi: tamamlandi,
      saat: saat,
      baslangic: baslangic,
      bitis: bitis,
      eklenmeTarihi: normalizedEklenme,
    );

    _box.put(task.id, task.toMap());
    return task;
  }

  // Güncelleme
  bool updateTask(Task updatedTask) {
    if (!_box.containsKey(updatedTask.id)) return false;
    _box.put(updatedTask.id, updatedTask.toMap());
    return true;
  }

  // Silme
  bool deleteTask(String id) {
    if (!_box.containsKey(id)) return false;
    _box.delete(id);
    return true;
  }

  // Tek görev
  Task? getTask(String id) {
    final map = _box.get(id);
    if (map == null) return null;
    return Task.fromMap(Map<String, dynamic>.from(map));
  }

  // Tüm görevler
  List<Task> getAllTasks() {
    return _box.values
        .map((e) => Task.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
}
