import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:upload_rapid/Features/upload/widget/Video_Zone.dart';

class VideoPreview extends StatelessWidget {
  const VideoPreview({super.key});

  @override
  Widget build(BuildContext context) {
    // FIX: sèvi ak context.watch pou widget la rebuild lè videoFile chanje
    final uploadProvider = context.watch<UploadProvider>();
    final videoFile = uploadProvider.videoFile;

    if (videoFile == null) {
      return const SizedBox.shrink();
    }

    // FIX PRENSIPAL: nou pase blobUrl dirèkteman kòm String
    // Pa pase PlatformFile ankò — evite file_picker bloke .path sou Web
    final String? blobUrl = uploadProvider.videoBlobUrl;

    if (blobUrl == null || blobUrl.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey, width: 0.2),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [VideoPlayerZone(blobUrl: blobUrl)],
      ),
    );
  }
}