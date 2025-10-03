// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get filter => 'Filtra';

  @override
  String get chooseType => 'Scegli tipo';

  @override
  String get daily => 'Quotidiano';

  @override
  String get weekly => 'Settimanale';

  @override
  String get monthly => 'Mensile';

  @override
  String get all => 'Tutti';

  @override
  String get personal => 'Personale';

  @override
  String get work => 'Lavoro';

  @override
  String get study => 'Studio';

  @override
  String get shopping => 'Shopping';

  @override
  String get private => 'Privato';

  @override
  String get chooseLanguage => 'Scegli lingua';

  @override
  String get english => 'Inglese';

  @override
  String get importance => 'Importanza';

  @override
  String get selectedTime => 'Ora selezionata';

  @override
  String get addNewTask => 'Aggiungi nuova attività';

  @override
  String get home => 'Home';

  @override
  String get calendar => 'Calendario';

  @override
  String get statistics => 'Statistiche';

  @override
  String get note => 'Nota';

  @override
  String get settings => 'Impostazioni';

  @override
  String get addTask => 'Aggiungi attività';

  @override
  String get enterName => 'Inserisci nome';

  @override
  String get noAnyTaskYet => 'Ancora nessuna attività';

  @override
  String get enterTaskName => 'Inserisci nome attività';

  @override
  String get chooseTaskType => 'Scegli tipo attività';

  @override
  String get chooseTaskPriority => 'Scegli priorità';

  @override
  String get chooseDateRange => 'Scegli intervallo date';

  @override
  String get chooseTime => 'Scegli orario';

  @override
  String get high => 'Alta';

  @override
  String get low => 'Bassa';

  @override
  String get medium => 'Media';

  @override
  String get noTaskToday => 'Nessuna attività per oggi';

  @override
  String get totalTasks => 'Totale attività';

  @override
  String get completed => 'Completate';

  @override
  String get pending => 'In sospeso';

  @override
  String get completionRate => 'Percentuale completamento';

  @override
  String get last7DaysActivity => 'Attività ultimi 7 giorni';

  @override
  String get monday => 'Lunedì';

  @override
  String get tuesday => 'Martedì';

  @override
  String get wednesday => 'Mercoledì';

  @override
  String get thursday => 'Giovedì';

  @override
  String get friday => 'Venerdì';

  @override
  String get saturday => 'Sabato';

  @override
  String get sunday => 'Domenica';

  @override
  String get title => 'Titolo';

  @override
  String get content => 'Contenuto';

  @override
  String get chooseDate => 'Scegli data';

  @override
  String get addNote => 'Aggiungi nota';

  @override
  String get mondayShort => 'Lun';

  @override
  String get tuesdayShort => 'Mar';

  @override
  String get wednesdayShort => 'Mer';

  @override
  String get thursdayShort => 'Gio';

  @override
  String get fridayShort => 'Ven';

  @override
  String get saturdayShort => 'Sab';

  @override
  String get sundayShort => 'Dom';

  @override
  String get enterNoteName => 'Inserisci nome nota...';

  @override
  String get enterNoteContent => 'Inserisci nota...';

  @override
  String get selectedDate => 'Data selezionata';

  @override
  String get upcomingFeatures => 'Funzionalità da aggiungere con Premium';

  @override
  String get feature1 => '1- Attività visibili ai membri del team o del gruppo';

  @override
  String get feature2 => '2- Creazione e gestione delle attività supportata dall\'intelligenza artificiale';

  @override
  String get feature3 => '3- Statistiche più complete e dettagliate';

  @override
  String get feature4 => '4- Utilizzo senza pubblicità';

  @override
  String get feature5 => '5- Possibilità di aggiungere file PDF';

  @override
  String get noTasksToday => 'Nessuna attività prevista per oggi';

  @override
  String get noTime => 'No time';

  @override
  String get saveTask => 'Salva';

  @override
  String get editTask => 'Modifica attività';

  @override
  String get close => 'Chiudi';

  @override
  String get type => 'Tipo';

  @override
  String get time => 'Ora';

  @override
  String get reminderTitle => 'Upcoming Task';

  @override
  String reminderBody(Object taskName) {
    return '$taskName will start in 15 minutes!';
  }

  @override
  String get expiredTitle => 'Task Expired';

  @override
  String expiredBody(Object taskName) {
    return '$taskName has expired.';
  }
}
