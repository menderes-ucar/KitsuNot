// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get filter => 'Filtrele';

  @override
  String get chooseType => 'Tür Seç';

  @override
  String get daily => 'Günlük';

  @override
  String get weekly => 'Haftalık';

  @override
  String get monthly => 'Aylık';

  @override
  String get all => 'Tümü';

  @override
  String get personal => 'Kişisel';

  @override
  String get work => 'İş';

  @override
  String get study => 'Ders';

  @override
  String get shopping => 'Alışveriş';

  @override
  String get private => 'Özel';

  @override
  String get chooseLanguage => 'Dil Seç';

  @override
  String get english => 'İngilizce';

  @override
  String get importance => 'Önem';

  @override
  String get selectedTime => 'Seçilen Zaman';

  @override
  String get addNewTask => 'Yeni Görev Ekle';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get calendar => 'Takvim';

  @override
  String get statistics => 'İstatistik';

  @override
  String get note => 'Not';

  @override
  String get settings => 'Ayarlar';

  @override
  String get addTask => 'Görev Ekle';

  @override
  String get enterName => 'Ad Gir';

  @override
  String get noAnyTaskYet => 'Henüz görev yok';

  @override
  String get enterTaskName => 'Görev Adı Gir';

  @override
  String get chooseTaskType => 'Görev Türü Seç';

  @override
  String get chooseTaskPriority => 'Görev Önemi Seç';

  @override
  String get chooseDateRange => 'Tarih Aralığı Seç';

  @override
  String get chooseTime => 'Saat Seç';

  @override
  String get high => 'Yüksek';

  @override
  String get low => 'Düşük';

  @override
  String get medium => 'Orta';

  @override
  String get noTaskToday => 'Bugün görev yok';

  @override
  String get totalTasks => 'Toplam Görev';

  @override
  String get completed => 'Tamamlandı';

  @override
  String get pending => 'Beklemede';

  @override
  String get completionRate => 'Tamamlama Oranı';

  @override
  String get last7DaysActivity => 'Son 7 Günlük Aktivite';

  @override
  String get monday => 'Pazartesi';

  @override
  String get tuesday => 'Salı';

  @override
  String get wednesday => 'Çarşamba';

  @override
  String get thursday => 'Perşembe';

  @override
  String get friday => 'Cuma';

  @override
  String get saturday => 'Cumartesi';

  @override
  String get sunday => 'Pazar';

  @override
  String get title => 'Başlık';

  @override
  String get content => 'İçerik';

  @override
  String get chooseDate => 'Tarih Seç';

  @override
  String get addNote => 'Not Ekle';

  @override
  String get mondayShort => 'Pts';

  @override
  String get tuesdayShort => 'Sal';

  @override
  String get wednesdayShort => 'Çar';

  @override
  String get thursdayShort => 'Per';

  @override
  String get fridayShort => 'Cum';

  @override
  String get saturdayShort => 'Cmt';

  @override
  String get sundayShort => 'Paz';

  @override
  String get enterNoteName => 'Not Adı Gir...';

  @override
  String get enterNoteContent => 'Not Gir...';

  @override
  String get selectedDate => 'Seçilen';

  @override
  String get upcomingFeatures => 'Premium ile gelecek özellikler';

  @override
  String get feature1 => '1- Görevlerin takım ya da grup üyelerine görünmesi';

  @override
  String get feature2 => '2- Yapay zeka destekli görev oluşturma ve yönetim';

  @override
  String get feature3 => '3- Daha kapsamlı istatistikler';

  @override
  String get feature4 => '4- Reklamsız deneyim';

  @override
  String get feature5 => '5- PDF dosyaları ekleme özelliği';

  @override
  String get noTasksToday => 'Bugün görev yok';

  @override
  String get noTime => 'Zaman yok';

  @override
  String get saveTask => 'Görevi Kaydet';

  @override
  String get editTask => 'Görevi Düzenle';

  @override
  String get close => 'Kapat';

  @override
  String get type => 'Tür';

  @override
  String get time => 'Zaman';

  @override
  String get reminderTitle => 'Yaklaşan Görev';

  @override
  String reminderBody(Object taskName) {
    return '$taskName görevinin başlamasına 15 dk kaldı!';
  }

  @override
  String get expiredTitle => 'Görev Süresi Doldu';

  @override
  String expiredBody(Object taskName) {
    return '$taskName görevinin süresi doldu.';
  }
}
