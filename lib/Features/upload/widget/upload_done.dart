import 'package:flutter/material.dart';

class UploadDone extends StatelessWidget {
  const UploadDone({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Center(child: Text("Upload fini 🎉"))],
    );
  }
}
