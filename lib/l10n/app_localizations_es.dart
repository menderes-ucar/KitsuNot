// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get filter => 'Filtrar';

  @override
  String get chooseType => 'Elegir tipo';

  @override
  String get daily => 'Diario';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensual';

  @override
  String get all => 'Todo';

  @override
  String get personal => 'Personal';

  @override
  String get work => 'Trabajo';

  @override
  String get study => 'Estudio';

  @override
  String get shopping => 'Compras';

  @override
  String get private => 'Privado';

  @override
  String get chooseLanguage => 'Elegir idioma';

  @override
  String get english => 'Inglés';

  @override
  String get importance => 'Importancia';

  @override
  String get selectedTime => 'Hora seleccionada';

  @override
  String get addNewTask => 'Agregar nueva tarea';

  @override
  String get home => 'Inicio';

  @override
  String get calendar => 'Calendario';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get note => 'Nota';

  @override
  String get settings => 'Configuración';

  @override
  String get addTask => 'Agregar tarea';

  @override
  String get enterName => 'Ingresar nombre';

  @override
  String get noAnyTaskYet => 'Aún no hay tareas';

  @override
  String get enterTaskName => 'Ingresar nombre de la tarea';

  @override
  String get chooseTaskType => 'Elegir tipo de tarea';

  @override
  String get chooseTaskPriority => 'Elegir prioridad';

  @override
  String get chooseDateRange => 'Elegir rango de fechas';

  @override
  String get chooseTime => 'Elegir hora';

  @override
  String get high => 'Alta';

  @override
  String get low => 'Baja';

  @override
  String get medium => 'Media';

  @override
  String get noTaskToday => 'No hay tareas para hoy';

  @override
  String get totalTasks => 'Tareas totales';

  @override
  String get completed => 'Completadas';

  @override
  String get pending => 'Pendientes';

  @override
  String get completionRate => 'Tasa de finalización';

  @override
  String get last7DaysActivity => 'Actividad últimos 7 días';

  @override
  String get monday => 'Lunes';

  @override
  String get tuesday => 'Martes';

  @override
  String get wednesday => 'Miércoles';

  @override
  String get thursday => 'Jueves';

  @override
  String get friday => 'Viernes';

  @override
  String get saturday => 'Sábado';

  @override
  String get sunday => 'Domingo';

  @override
  String get title => 'Título';

  @override
  String get content => 'Contenido';

  @override
  String get chooseDate => 'Elegir fecha';

  @override
  String get addNote => 'Agregar nota';

  @override
  String get mondayShort => 'Lun';

  @override
  String get tuesdayShort => 'Mar';

  @override
  String get wednesdayShort => 'Mié';

  @override
  String get thursdayShort => 'Jue';

  @override
  String get fridayShort => 'Vie';

  @override
  String get saturdayShort => 'Sáb';

  @override
  String get sundayShort => 'Dom';

  @override
  String get enterNoteName => 'Ingresar nombre de la nota...';

  @override
  String get enterNoteContent => 'Ingresar nota...';

  @override
  String get selectedDate => 'Fecha seleccionada';

  @override
  String get upcomingFeatures => 'Funciones que se agregarán con Premium';

  @override
  String get feature1 => '1- Tareas visibles para los miembros del equipo o del grupo';

  @override
  String get feature2 => '2- Creación y gestión de tareas con soporte de inteligencia artificial';

  @override
  String get feature3 => '3- Estadísticas más completas y detalladas';

  @override
  String get feature4 => '4- Uso sin anuncios';

  @override
  String get feature5 => '5- Posibilidad de añadir archivos PDF';

  @override
  String get noTasksToday => 'No hay tareas para hoy';

  @override
  String get noTime => 'No time';

  @override
  String get saveTask => 'Guardar';

  @override
  String get editTask => 'Editar tarea';

  @override
  String get close => 'Cerrar';

  @override
  String get type => 'Tipo';

  @override
  String get time => 'Hora';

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
