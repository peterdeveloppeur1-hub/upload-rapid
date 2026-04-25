import 'package:flutter/material.dart';

class CompressionWidget extends StatelessWidget {
  const CompressionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Center(child: Text("Compression en cours..."))],
    );
  }
}
