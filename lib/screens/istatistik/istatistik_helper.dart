import '../../models/task.dart';

class IstatistikHelper {
  /// Son 7 günü gün bazında döndürür
  static List<DateTime> son7Gun() {
    final now = DateTime.now();
    return List.generate(7, (i) {
      final day = now.subtract(Duration(days: 6 - i));
      return DateTime(day.year, day.month, day.day);
    });
  }

  /// Görevleri son 7 güne göre grupla
  static List<int> gorevler(List<Task> tasks) {
    final son7gun = son7Gun();
    final List<int> gorevSayilari = List<int>.filled(7, 0);

    for (var t in tasks) {
      final kullanilacakTarih = t.baslangic ?? t.eklenmeTarihi ?? DateTime.now();

      final gun = DateTime(
        kullanilacakTarih.year,
        kullanilacakTarih.month,
        kullanilacakTarih.day,
      );

      final index = son7gun.indexWhere((d) =>
      d.year == gun.year && d.month == gun.month && d.day == gun.day);

      if (index != -1) {
        gorevSayilari[index] += 1;
      }
    }

    return gorevSayilari;
  }
}
