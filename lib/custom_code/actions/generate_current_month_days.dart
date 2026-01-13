// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<int>> generateCurrentMonthDays() async {
  // Add your function code here!
  final now = DateTime.now();
  final lastDay = DateTime(now.year, now.month + 1, 0).day;
  return List.generate(lastDay, (index) => index + 1);
}
