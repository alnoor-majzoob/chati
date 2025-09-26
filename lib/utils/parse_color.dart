import 'package:flutter/material.dart';

Color parseColor(String hexColor) {
  hexColor = hexColor.toUpperCase().replaceAll("#", "");
  if (hexColor.length == 6) {
    // Add alpha FF if not provided
    hexColor = "FF$hexColor";
  }
  return Color(int.parse(hexColor, radix: 16));
}
