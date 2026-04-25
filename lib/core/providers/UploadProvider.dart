import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart'; // Chanje dart:io pou

enum UploadStep { idle, seo, preview, compressing, uploading, done }

class UploadProvider extends ChangeNotifier {
  UploadStep step = UploadStep.idle;

  PlatformFile? videoFile;
  String titre = '';
  String description = '';
  List<String> tags = [];

  void setVideo(PlatformFile file) {
    videoFile = file;
    step = UploadStep.seo;
    notifyListeners();
  }

  void setSeo(String tit, String deskripsyon, List<String> ListTags) {
    titre = tit;
    description = deskripsyon;
    tags = ListTags;

    notifyListeners();
  }

  void StartCopression() {
    step = UploadStep.compressing;
    notifyListeners();

    Future.delayed(const Duration(seconds: 5), () {
      StartUpload();
    });
  }

  void StartUpload() {
    step = UploadStep.uploading;
    notifyListeners();

    Future.delayed(const Duration(seconds: 5), () {
      finish();
    });
  }

  void finish() {
    step = UploadStep.done;
    notifyListeners();
  }
}
