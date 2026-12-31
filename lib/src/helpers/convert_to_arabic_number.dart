import 'package:flutter/widgets.dart';

/// Converts Western ASCII digits (`0-9`) in [number] to Arabic-Indic digits
/// (`٠-٩`).
String convertToArabicNumber(String number) {
  String res = '';
  const arabics = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  for (final element in number.characters) {
    res += arabics[int.parse(element)];
  }
  return res;
}
