// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/services.dart';

class IndianCurrencyTextField extends StatefulWidget {
  const IndianCurrencyTextField({
    super.key,
    this.width,
    this.height,
    this.amount,
  });

  final double? width;
  final double? height;
  final String? amount;

  @override
  State<IndianCurrencyTextField> createState() => _FormatCurState();
}

class _FormatCurState extends State<IndianCurrencyTextField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: _formatIndian(widget.amount),
    );
  }

  @override
  void didUpdateWidget(covariant IndianCurrencyTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.amount != oldWidget.amount) {
      final formatted = _formatIndian(widget.amount);
      _controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  String _formatIndian(String? input) {
    if (input == null || input.isEmpty) return '';

    final digits = input.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length <= 3) return digits;

    final last3 = digits.substring(digits.length - 3);
    final remaining = digits.substring(0, digits.length - 3);

    final formattedRemaining = remaining.replaceAllMapped(
      RegExp(r'\B(?=(\d{2})+(?!\d))'),
      (_) => ',',
    );

    return '$formattedRemaining,$last3';
  }

  // void _onTextChanged(String value) {
  //   final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
  //   FFAppState().amount = digits;
  // }
  void _onTextChanged(String value) {
    // Remove commas / non-digits
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');

    // Format for display
    final formatted = _formatIndian(digits);

    // Update TextField immediately (THIS WAS MISSING)
    if (formatted != _controller.text) {
      _controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }

    // Update AppState with clean value
    FFAppState().amount = digits;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              '₹',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          IntrinsicWidth(
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: '0',
                hintStyle: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              textAlign: TextAlign.left,
              onChanged: _onTextChanged,
            ),
            // IntrinsicWidth(
            //   child: TextField(
            //     controller: _controller,
            //     keyboardType: TextInputType.number,
            //     inputFormatters: [
            //       FilteringTextInputFormatter.digitsOnly,
            //     ],
            //     style: const TextStyle(
            //       fontSize: 48,
            //       fontWeight: FontWeight.bold,
            //       color: Colors.white,
            //     ),
            //     decoration: const InputDecoration(
            //       border: InputBorder.none,
            //       hintText: '0',
            //     ),
            //     onChanged: _onTextChanged,
            //   ),
          ),
        ],
      ),
    );
  }
}
