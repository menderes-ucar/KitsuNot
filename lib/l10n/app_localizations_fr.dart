// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get filter => 'Filtrer';

  @override
  String get chooseType => 'Choisir le type';

  @override
  String get daily => 'Quotidien';

  @override
  String get weekly => 'Hebdomadaire';

  @override
  String get monthly => 'Mensuel';

  @override
  String get all => 'Tous';

  @override
  String get personal => 'Personnel';

  @override
  String get work => 'Travail';

  @override
  String get study => 'Études';

  @override
  String get shopping => 'Shopping';

  @override
  String get private => 'Privé';

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get english => 'Anglais';

  @override
  String get importance => 'Importance';

  @override
  String get selectedTime => 'Heure sélectionnée';

  @override
  String get addNewTask => 'Ajouter une nouvelle tâche';

  @override
  String get home => 'Accueil';

  @override
  String get calendar => 'Calendrier';

  @override
  String get statistics => 'Statistiques';

  @override
  String get note => 'Note';

  @override
  String get settings => 'Paramètres';

  @override
  String get addTask => 'Ajouter une tâche';

  @override
  String get enterName => 'Entrer le nom';

  @override
  String get noAnyTaskYet => 'Aucune tâche pour le moment';

  @override
  String get enterTaskName => 'Entrer le nom de la tâche';

  @override
  String get chooseTaskType => 'Choisir le type de tâche';

  @override
  String get chooseTaskPriority => 'Choisir la priorité';

  @override
  String get chooseDateRange => 'Choisir la période';

  @override
  String get chooseTime => 'Choisir l\'heure';

  @override
  String get high => 'Élevée';

  @override
  String get low => 'Faible';

  @override
  String get medium => 'Moyenne';

  @override
  String get noTaskToday => 'Pas de tâche pour aujourd\'hui';

  @override
  String get totalTasks => 'Tâches totales';

  @override
  String get completed => 'Terminées';

  @override
  String get pending => 'En attente';

  @override
  String get completionRate => 'Taux d\'achèvement';

  @override
  String get last7DaysActivity => 'Activité des 7 derniers jours';

  @override
  String get monday => 'Lundi';

  @override
  String get tuesday => 'Mardi';

  @override
  String get wednesday => 'Mercredi';

  @override
  String get thursday => 'Jeudi';

  @override
  String get friday => 'Vendredi';

  @override
  String get saturday => 'Samedi';

  @override
  String get sunday => 'Dimanche';

  @override
  String get title => 'Titre';

  @override
  String get content => 'Contenu';

  @override
  String get chooseDate => 'Choisir la date';

  @override
  String get addNote => 'Ajouter une note';

  @override
  String get mondayShort => 'Lun';

  @override
  String get tuesdayShort => 'Mar';

  @override
  String get wednesdayShort => 'Mer';

  @override
  String get thursdayShort => 'Jeu';

  @override
  String get fridayShort => 'Ven';

  @override
  String get saturdayShort => 'Sam';

  @override
  String get sundayShort => 'Dim';

  @override
  String get enterNoteName => 'Entrer le nom de la note...';

  @override
  String get enterNoteContent => 'Entrer la note...';

  @override
  String get selectedDate => 'Date sélectionnée';

  @override
  String get upcomingFeatures => 'Fonctionnalités à ajouter avec Premium';

  @override
  String get feature1 => '1- Tâches visibles par les membres de l\'équipe ou du groupe';

  @override
  String get feature2 => '2- Création et gestion des tâches assistées par intelligence artificielle';

  @override
  String get feature3 => '3- Statistiques plus complètes et détaillées';

  @override
  String get feature4 => '4- Utilisation sans publicité';

  @override
  String get feature5 => '5- Possibilité d\'ajouter des fichiers PDF';

  @override
  String get noTasksToday => 'Aucune tâche prévue pour aujourd\'hui';

  @override
  String get noTime => 'No time';

  @override
  String get saveTask => 'Enregistrer la tâche';

  @override
  String get editTask => 'Modifier la tâche';

  @override
  String get close => 'Fermer';

  @override
  String get type => 'Type';

  @override
  String get time => 'Heure';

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
