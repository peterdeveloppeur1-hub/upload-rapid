import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Langservices {
  static Map<String, dynamic> _data = {};

  static Future load(String lang) async {
    String jsonString = await rootBundle.loadString(
      'assets/Langues/$lang.json',
    );

    _data = json.decode(jsonString);

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('lang', lang);
  }

  static String traduir(String key) {
    return _data[key] ?? key;
  }

  static Future<String> GetSavedLang() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('lang') ?? 'fr';
  }
}
