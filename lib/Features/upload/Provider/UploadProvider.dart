import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

enum UploadStep { idle, seo, preview, compressing, uploading, done }

class UploadProvider extends ChangeNotifier {
  UploadStep _step = UploadStep.idle;
  UploadStep get step => _step;

  PlatformFile? videoFile;

  // FIX: Blob URL separe — pa janm sèvi ak videoFile.path sou Web
  String? videoBlobUrl;

  String titre = '';
  String description = '';
  List<String> tags = [];

  bool _cancelled = false;

  void setVideo(PlatformFile file, {String? blobUrl}) {
    videoFile = file;
    videoBlobUrl = blobUrl;
    _step = UploadStep.seo;
    notifyListeners();
  }

  void setSeo(String tit, String deskripsyon, List<String> listTags) {
    titre = tit;
    description = deskripsyon;
    tags = listTags;
    _step = UploadStep.preview;
    notifyListeners();
  }

  void startCompression() {
    _cancelled = false;
    _step = UploadStep.compressing;
    notifyListeners();

    Future.delayed(const Duration(seconds: 5), () {
      if (!_cancelled) startUpload();
    });
  }

  void startUpload() {
    if (_cancelled) return;
    _step = UploadStep.uploading;
    notifyListeners();

    Future.delayed(const Duration(seconds: 5), () {
      if (!_cancelled) finish();
    });
  }

  void finish() {
    if (_cancelled) return;
    _step = UploadStep.done;
    notifyListeners();
  }

  void reset() {
    _cancelled = true;
    _step = UploadStep.idle;
    videoFile = null;
    videoBlobUrl = null;
    titre = '';
    description = '';
    tags = [];
    notifyListeners();
  }

  @override
  void dispose() {
    _cancelled = true;
    super.dispose();
  }
}
