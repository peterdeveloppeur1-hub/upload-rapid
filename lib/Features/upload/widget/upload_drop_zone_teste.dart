import 'dart:io';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:flutter/material.dart';
import 'package:upload_rapid/Features/upload/widget/seo_dialog.dart';

class UploadDropZoneTeste extends StatelessWidget {
  const UploadDropZoneTeste({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('UploadDropZoneTeste'),
        TextButton(
          child: Text('Upload video'),
          onPressed: () {
            File fakeFile = File('Imágenes/12.mp4');
            context.read<UploadProvider>().setVideo(fakeFile);
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => SEODialog(),
            );
          },
        ),
      ],
    );
  }
}
