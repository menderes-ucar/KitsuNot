import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class IstatistikChart extends StatelessWidget {
  final List<int> gorevSayilari;
  final List<DateTime> son7gun;
  final Map<int, String> gunIsimleri;

  const IstatistikChart({
    super.key,
    required this.gorevSayilari,
    required this.son7gun,
    required this.gunIsimleri,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Son 7 Günlük Aktivite",
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: (gorevSayilari.isNotEmpty
                    ? gorevSayilari.reduce((a, b) => a > b ? a : b) + 2
                    : 5)
                    .toDouble(),
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                        showTitles: true, interval: 1, reservedSize: 28),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) {
                        int index = value.toInt();
                        if (index >= 0 && index < son7gun.length) {
                          final tarih = son7gun[index];
                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            child: Text(
                              gunIsimleri[tarih.weekday] ?? "",
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 10),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  topTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(7, (index) {
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: gorevSayilari[index].toDouble(),
                        color: Colors.white70,
                        width: 20,
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
