import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

Color getImportanceColor(String onem) {
  if (onem == "high") return Colors.red;
  if (onem == "medium") return Colors.orange;
  return Colors.green;
}

String getImportanceText(BuildContext context, String onem) {
  final loc = AppLocalizations.of(context)!;
  switch (onem) {
    case "high": return loc.high;
    case "medium": return loc.medium;
    default: return loc.low;
  }
}

bool isSameDate(DateTime? a, DateTime? b) {
  if (a == null || b == null) return false;
  return a.year == b.year && a.month == b.month && a.day == b.day;
}
