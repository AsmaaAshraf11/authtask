import 'package:flutter/cupertino.dart';

String arNumber(String input) {
  const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  for (int i = 0; i < english.length; i++) {
    input = input.replaceAll(english[i], arabic[i]);
  }
  return input;
}

double roundedValue(double value) {
  return (value * 100).round() / 100;
}

String hourDigits(int item) {
  return item < 10 ? item.toString().padLeft(2, '0') : item.toString();
}

// convert hex code to color
Color hexToColor(String hex) {
  hex = hex.replaceFirst('#', '');
  return Color(int.parse('FF$hex', radix: 16));
}