import 'dart:math' as math;

import 'package:flutter/services.dart';

/// Keeps 10 digits and shows them as "98300 12345". A pasted +91 prefix is dropped.
class MobileNumberFormatter extends TextInputFormatter {
  const MobileNumberFormatter();

  static const int _length = 10;
  static const int _groupLength = 5;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var digits = _digitsOf(newValue.text);
    final caret = newValue.selection.isValid ? newValue.selection.extentOffset : newValue.text.length;
    var digitsBeforeCaret = _digitsOf(newValue.text.substring(0, caret)).length;

    if (digits.length == _length + 2 && digits.startsWith('91')) {
      digits = digits.substring(2);
      digitsBeforeCaret = math.max(0, digitsBeforeCaret - 2);
    }
    if (digits.length > _length) digits = digits.substring(0, _length);
    digitsBeforeCaret = math.min(digitsBeforeCaret, digits.length);

    final text = group(digits);
    final offset = digitsBeforeCaret > _groupLength ? digitsBeforeCaret + 1 : digitsBeforeCaret;
    return TextEditingValue(text: text, selection: TextSelection.collapsed(offset: offset));
  }

  /// "9830012345" as "98300 12345".
  static String group(String digits) => digits.length > _groupLength
      ? '${digits.substring(0, _groupLength)} ${digits.substring(_groupLength)}'
      : digits;

  String _digitsOf(String text) => text.replaceAll(RegExp(r'\D'), '');
}
