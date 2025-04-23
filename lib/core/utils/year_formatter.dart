import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class YearFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (int.parse(oldValue.text) < 1900) {
      return TextEditingValue(
        text: '1900',
        selection: TextSelection.collapsed(offset: 4),
      );
    } else if (int.parse(oldValue.text) > DateTime.now().year) {
      return TextEditingValue(
        text: DateTime.now().year.toString(),
        selection: TextSelection.collapsed(offset: 4),
      );
    } else {
      return newValue;
    }
  }
}
