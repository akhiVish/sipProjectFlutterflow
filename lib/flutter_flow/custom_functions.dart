import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';

String? formatIndianCurrency(String? inputString) {
  // formate indian currency without any symbol
  if (inputString == null || inputString.isEmpty) return null;

  // Parse the input string to a double
  double amount = double.tryParse(inputString) ?? 0.0;

  // Format the amount to Indian currency style
  String formattedAmount = NumberFormat('#,##,##0.00', 'en_IN').format(amount);

  return formattedAmount;
}

String? addOrdinalSuffix(int? number) {
  if (number == null) return '';

  if (number >= 11 && number <= 13) {
    return '${number}th';
  }

  switch (number % 10) {
    case 1:
      return '${number}st';
    case 2:
      return '${number}nd';
    case 3:
      return '${number}rd';
    default:
      return '${number}th';
  }
}
