import 'package:flutter/material.dart';

class SeoProvider extends ChangeNotifier {
  List<String> _tags = [];

  // Getter pou aksede a tags yo
  List<String> get tags => _tags;

  // Metòd pou mete nouvo tags (lè w peze Auto-Generate)
  void updateTags(List<String> newTags) {
    _tags = List.from(newTags);
    notifyListeners(); // Sa ap fòse UI a rafrechi
  }

  // Metòd pou netwaye tags yo
  void clearTags() {
    _tags.clear();
    notifyListeners();
  }

  // Metòd pou ajoute yon sèl tag (si bezwen)
  void addTag(String tag) {
    if (!_tags.contains(tag)) {
      _tags.add(tag);
      notifyListeners();
    }
  }
}
