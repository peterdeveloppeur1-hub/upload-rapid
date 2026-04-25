import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:upload_rapid/Features/upload/widget/upload_drop_zone.dart';
import 'package:upload_rapid/Features/upload/widget/video_preview.dart';
import 'package:upload_rapid/Features/upload/widget/compression_widget.dart';
import 'package:upload_rapid/Features/upload/widget/upload_progress.dart';
import 'package:upload_rapid/Features/upload/widget/upload_done.dart';

class VideoUploadZone extends StatelessWidget {
  const VideoUploadZone({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UploadProvider>();

    return AnimatedSwitcher(
      duration: Duration(microseconds: 400),
      child: _BuildStep(provider),
    );
  }

  _BuildStep(UploadProvider provider) {
    switch (provider.step) {
      case UploadStep.idle:
        return Upload_drop_Zone();

      case UploadStep.seo:
        return Upload_drop_Zone();

      case UploadStep.preview:
        return VideoPreview();

      case UploadStep.compressing:
        return CompressionWidget();

      case UploadStep.uploading:
        return UploadProgress();

      case UploadStep.done:
        return UploadDone();

      default:
        return VideoUploadZone();
    }
  }
}
