import 'package:flutter/material.dart';

class LanguageManager {
  static final ValueNotifier<String> currentLanguageNotifier = ValueNotifier<String>('English');

  static String get currentLanguage => currentLanguageNotifier.value;

  static void setLanguage(String language) {
    currentLanguageNotifier.value = language;
  }
}
