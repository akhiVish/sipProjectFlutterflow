// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<DateTime?> calculateNextSipDate(int? selectedDay) async {
  if (selectedDay == null) return null;

  // Get local "today" without time
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  // Build selected date WITHOUT time (local)
  final selectedDate = DateTime(
    today.year,
    today.month,
    selectedDay,
  );

  // If selected date is today or future → same month
  if (!selectedDate.isBefore(today)) {
    return DateTime(
      today.year,
      today.month + 1,
      selectedDay,
    );
  }

  // If selected date is past → next month
  return DateTime(
    today.year,
    today.month + 2,
    selectedDay,
  );
  // Add your function code here!
}
