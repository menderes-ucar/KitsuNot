class Task {
  final String id;
  final String ad;
  final String tur;
  final String onem;
  bool tamamlandi;
  final DateTime? saat;
  final DateTime? baslangic;
  final DateTime? bitis;

  // 🔹 yeni alan
  final DateTime eklenmeTarihi;

  Task({
    required this.id,
    required this.ad,
    required this.tur,
    required this.onem,
    required this.tamamlandi,
    this.saat,
    this.baslangic,
    this.bitis,
    required this.eklenmeTarihi, // 🔹 zorunlu yaptık
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ad': ad,
      'tur': tur,
      'onem': onem,
      'tamamlandi': tamamlandi,
      'saat': saat?.toIso8601String(),
      'baslangic': baslangic?.toIso8601String(),
      'bitis': bitis?.toIso8601String(),
      'eklenmeTarihi': eklenmeTarihi.toIso8601String(), // 🔹 eklendi
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] ?? '',
      ad: map['ad'] ?? '',
      tur: map['tur'] ?? '',
      onem: map['onem'] ?? '',
      tamamlandi: map['tamamlandi'] ?? false,
      saat: map['saat'] != null ? DateTime.parse(map['saat']) : null,
      baslangic: map['baslangic'] != null ? DateTime.parse(map['baslangic']) : null,
      bitis: map['bitis'] != null ? DateTime.parse(map['bitis']) : null,
      eklenmeTarihi: map['eklenmeTarihi'] != null
          ? DateTime.parse(map['eklenmeTarihi'])
          : DateTime.now(), // 🔹 geriye dönük kayıtlar için fallback
    );
  }
}
