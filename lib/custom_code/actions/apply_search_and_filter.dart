// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<dynamic>> applySearchAndFilter(
  List<dynamic>? allFunds,
  String? searchText,
  String? selectedCategory,
) async {
  // Add your function code here!
  //  // Normalize search text
  final query = searchText?.toLowerCase().trim();

  return allFunds!.where((fund) {
    // -------- Safe Reads --------
    final fundName = (fund['fundName'] ?? '').toString().toLowerCase();

    final List<dynamic> tags = fund['tags'] is List ? fund['tags'] : [];

    // -------- Search Match --------
    final bool searchMatch = query!.isEmpty || fundName.contains(query);

    // -------- Category Match --------
    final bool categoryMatch =
        selectedCategory == 'all' || tags.contains(selectedCategory);

    // -------- Final Condition --------
    return searchMatch && categoryMatch;
  }).toList();
}
