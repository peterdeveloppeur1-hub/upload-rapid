import 'package:flutter/material.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';

import 'package:upload_rapid/core/utils/web_utils.dart'
    if (dart.library.io) 'package:upload_rapid/core/utils/stub_utils.dart'
    as web_utils;

import 'package:upload_rapid/Features/upload/widget/seo_dialog.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class Upload_drop_Zone extends StatefulWidget {
  const Upload_drop_Zone({super.key});

  @override
  State<Upload_drop_Zone> createState() => _VideoUploadZoneState();
}

class _VideoUploadZoneState extends State<Upload_drop_Zone> {
  bool _isDragging = false;
  static const int maxSizeBytes = 500 * 1024 * 1024; // 500MB

  void _openSeoDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => const SEODialog(),
    );
  }

  Future<void> _pickVideo(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4', 'mov', 'avi', 'mkv'],
      withData: kIsWeb,
    );

    if (result != null) {
      final file = result.files.single;

      if (file.size > maxSizeBytes) {
        _showError("Videyo a twò gwo! Limit lan se 150MB.");
        return;
      }

      String? blobUrl;
      if (kIsWeb) {
        // Kreye Blob URL — bytes lib apre sa
        blobUrl = web_utils.createBlobUrl(file.bytes!);
      }

      if (!mounted) return;
      final provider = Provider.of<UploadProvider>(context, listen: false);
      provider.setVideo(
        PlatformFile(
          name: file.name,
          size: file.size,
          path: kIsWeb ? null : file.path, // Sou Web path = null — pa touche l
          bytes: null, // Pa kenbe bytes nan RAM
        ),
        blobUrl: blobUrl, // FIX: Blob URL pase separeman nan provider
      );

      if (mounted) _openSeoDialog(context);
    }
  }

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  @override
  Widget build(BuildContext context) {
    final uploadProvider = Provider.of<UploadProvider>(context, listen: false);

    return DropTarget(
      onDragEntered: (details) => setState(() => _isDragging = true),
      onDragExited: (details) => setState(() => _isDragging = false),
      onDragDone: (details) async {
        setState(() => _isDragging = false);

        if (details.files.isNotEmpty) {
          final droppedFile = details.files.first;
          final int fileSize = await droppedFile.length();

          final allowedExtensions = ['mp4', 'mov', 'avi', 'mkv'];
          final bool isAllowedVideo = allowedExtensions.any(
            (ext) => droppedFile.name.toLowerCase().endsWith('.$ext'),
          );

          if (!isAllowedVideo) {
            _showError("Sèlman mp4, mov, avi, mkv ki aksepte!");
            return;
          }

          if (fileSize > maxSizeBytes) {
            _showError("Fichye sa a depase 150MB!");
            return;
          }

          String? blobUrl;
          String? filePath;

          if (kIsWeb) {
            // Lis bytes, kreye Blob URL, epi libere bytes imedyatman
            final bytes = await droppedFile.readAsBytes();
            blobUrl = web_utils.createBlobUrl(bytes);
            // bytes lib pou GC apre liy sa a
          } else {
            filePath = droppedFile.path;
          }

          uploadProvider.setVideo(
            PlatformFile(
              name: droppedFile.name,
              size: fileSize,
              path: filePath,
              bytes: null, // Pa kenbe bytes nan RAM
            ),
            blobUrl: blobUrl,
          );

          if (mounted) _openSeoDialog(context);
        }
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 60),
        width: double.infinity,
        decoration: BoxDecoration(
          color: _isDragging ? Colors.blue.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isDragging ? Colors.blue : Colors.grey.shade200,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _pickVideo(context),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF6366F1),
                  ),
                  child: const Icon(
                    Icons.upload_sharp,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              Langservices.traduir('search_fille'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(Langservices.traduir('drag_fille')),
          ],
        ),
      ),
    );
  }
}
