import 'package:flutter/services.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final newText = newValue.text;
    final digitsOnly = newText.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.isEmpty) {
      return const TextEditingValue(
        selection: TextSelection.collapsed(offset: 0),
      );
    } else {
      final formattedText = r'$' + digitsOnly;

      var newOffset = newValue.selection.end;
      if (!oldValue.text.startsWith(r'$') &&
          formattedText.startsWith(r'$') &&
          formattedText.isNotEmpty) {
        newOffset++;
      }

      newOffset = newOffset.clamp(0, formattedText.length);

      return TextEditingValue(
        text: formattedText,
        selection: TextSelection.collapsed(offset: newOffset),
      );
    }
  }
}
