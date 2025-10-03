import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../models/task.dart';
import 'takvim_helper.dart';

class TakvimCalendar extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Function(DateTime selected, DateTime focused) onDaySelected;
  final List<Task> tasks;

  const TakvimCalendar({
    super.key,
    required this.focusedDay,
    required this.selectedDay,
    required this.onDaySelected,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    return TableCalendar<Task>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: focusedDay,
      selectedDayPredicate: (day) => isSameDate(selectedDay, day),
      onDaySelected: onDaySelected,
      eventLoader: (day) =>
          tasks.where((t) => isSameDate(t.baslangic, day)).toList(),
      calendarStyle: const CalendarStyle(
        todayDecoration: BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(
          color: Colors.orangeAccent,
          shape: BoxShape.circle,
        ),
      ),
      calendarBuilders: CalendarBuilders(
        markerBuilder: (context, day, dayTasks) {
          if (dayTasks.isEmpty) return null;
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: dayTasks.take(3).map((task) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 1),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: getImportanceColor(task.onem),
                  shape: BoxShape.circle,
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
