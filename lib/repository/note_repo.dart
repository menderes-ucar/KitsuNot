import 'dart:math';
import 'package:hive/hive.dart';
import '../models/not.dart';

class NoteRepository {
  final Box _box = Hive.box('notBox');

  String _generateId() => Random().nextInt(1000000).toString();

  // Not ekleme
  Not addNot({
    required String ad,
    required String icerik,
  }) {
    final not = Not(
      id: _generateId(),
      ad: ad,
      icerik: icerik,
    );
    _box.put(not.id, not.toMap());
    return not;
  }

  // Güncelleme
  bool updateNot(String id, {String? ad, String? icerik}) {
    if (!_box.containsKey(id)) return false;

    final mevcut = Not.fromMap(Map<String, dynamic>.from(_box.get(id)));
    final guncel = Not(
      id: mevcut.id,
      ad: ad ?? mevcut.ad,
      icerik: icerik ?? mevcut.icerik,
    );
    _box.put(id, guncel.toMap());
    return true;
  }

  // Silme
  bool deleteNot(String id) {
    if (!_box.containsKey(id)) return false;
    _box.delete(id);
    return true;
  }

  // Tek not
  Not? getNot(String id) {
    final map = _box.get(id);
    if (map == null) return null;
    return Not.fromMap(Map<String, dynamic>.from(map));
  }

  // Tüm notlar
  List<Not> getAllNot() {
    return _box.values
        .map((e) => Not.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
}
