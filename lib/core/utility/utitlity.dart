import 'dart:core';

class Utitlity {
  static String capitalize(String text) {
    if (text.isEmpty) return "";

    return "${text[0].toUpperCase()}${text.substring(1, text.length)}";
  }
}
