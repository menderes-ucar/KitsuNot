import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/task.dart';
import '../../repository/gorev_repo.dart';
import '../../l10n/app_localizations.dart';
import 'takvim_calendar.dart';
import 'takvim_task_list.dart';
import 'takvim_helper.dart';

final TaskRepository repo = TaskRepository();

class TakvimScreen extends StatefulWidget {
  const TakvimScreen({super.key});

  @override
  State<TakvimScreen> createState() => _TakvimScreenState();
}

class _TakvimScreenState extends State<TakvimScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late Box tasksBox;

  @override
  void initState() {
    super.initState();
    tasksBox = Hive.box('tasksBox');
    tasksBox.listenable().addListener(() => setState(() {}));
  }

  List<Task> _getTasksForDay(DateTime day) {
    return tasksBox.values
        .map((e) => Task.fromMap(Map<String, dynamic>.from(e)))
        .where((t) => t.baslangic != null && isSameDate(t.baslangic, day))
        .toList();
  }

  void _refreshCalendar() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final selectedTasks =
    _selectedDay == null ? _getTasksForDay(DateTime.now()) : _getTasksForDay(_selectedDay!);

    return Scaffold(
      body: Container(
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
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))
                  ],
                ),
                child: TakvimCalendar(
                  focusedDay: _focusedDay,
                  selectedDay: _selectedDay,
                  onDaySelected: (selected, focused) {
                    setState(() {
                      _selectedDay = selected;
                      _focusedDay = focused;
                    });
                  },
                  tasks: _getTasksForDay(DateTime.now()),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: TakvimTaskList(
                  tasks: selectedTasks,
                  onRefresh: _refreshCalendar,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
