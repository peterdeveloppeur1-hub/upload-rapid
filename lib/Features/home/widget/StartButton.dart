import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class StartButton extends StatelessWidget {
  const StartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        context.go('/upload-guard');
      },

      icon: Icon(Icons.file_upload_outlined, size: 24, color: Colors.white),
      label: Text(Langservices.traduir('upload_video')),

      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6366F1), // Koulè Indigo/Ble
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 22),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 0,
      ),
    );
  }
}
