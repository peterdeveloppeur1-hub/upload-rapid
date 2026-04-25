import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:upload_rapid/core/services/Ffpeg_audio_Extragtor.dart';
import 'package:upload_rapid/core/services/Gemini_seo_services.dart';

class AutoGenereSeoButton extends StatefulWidget {
  final void Function(String title, String description, List<String> tags)
  Seo_genered;

  const AutoGenereSeoButton({super.key, required this.Seo_genered});

  @override
  State createState() {
    return _AutoGenereSeoButtonState();
  }
}

class _AutoGenereSeoButtonState extends State<AutoGenereSeoButton> {
  bool _isLoading = false;
  String _statusText = 'Auto SEO';

  @override
  Widget build(BuildContext context) {
    // 1. Nou sèvi ak yon Row pou bouton an pa okipe tout lajè liy lan
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ElevatedButton(
          onPressed: () {
            widget.Seo_genered(tit, deskripsyon, tags);
          },
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero, // Pou gradyan an kole nan rebò yo
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
          ),
          child: Ink(
            decoration: BoxDecoration(
              // 2. Gradyan an rete la jan ou te mande l la
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.pink],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Container(
              // 3. NOU RETIRE "alignment: Alignment.center" la isit la
              // Se li ki te fòse bouton an pran tout lajè a
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Row(
                children: [
                  _isLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(
                          Icons.auto_awesome,
                          size: 20,
                          color: Colors.white,
                        ),
                  Text(
                    _isLoading ? 'Generating...' : 'Auto SEO',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
