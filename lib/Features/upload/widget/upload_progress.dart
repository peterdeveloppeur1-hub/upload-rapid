import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';

class UploadProgress extends StatelessWidget {
  const UploadProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Center(child: Text("Uploading...")),
        TextButton(
          onPressed: () {
            context.read<UploadProvider>().finish();
          },
          child: const Text('Finish'),
        ),
      ],
    );
  }
}
