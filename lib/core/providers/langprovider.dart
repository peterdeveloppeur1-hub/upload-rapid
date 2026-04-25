import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class LangProvider extends ChangeNotifier {
  String currentLang = 'fr';

  Future init() async {
    currentLang = await Langservices.GetSavedLang();

    await Langservices.load(currentLang);
    notifyListeners();
  }

  Future changeLang(String lang) async {
    currentLang = lang;
    await Langservices.load(lang);
    notifyListeners(); // 🔥 refresh otomatik
  }
}
