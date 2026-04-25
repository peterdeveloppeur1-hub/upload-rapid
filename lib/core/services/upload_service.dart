import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<List<String>> pickAndUploadImages() async {
  try {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true, // 🔥 ENPÒTAN
      withData: true,
    );

    if (result == null) return [];

    List<String> urls = [];

    for (var file in result.files) {
      Uint8List bytes = file.bytes!;

      String ext = (file.extension ?? 'jpg').toLowerCase();
      if (ext == 'jpg') ext = 'jpeg';

      final fileName =
          'posts/${DateTime.now().millisecondsSinceEpoch}_${file.name}';

      await supabase.storage
          .from('images')
          .uploadBinary(
            fileName,
            bytes,
            fileOptions: FileOptions(contentType: 'image/$ext'),
          );

      final url = supabase.storage.from('images').getPublicUrl(fileName);

      urls.add(url);
    }

    return urls;
  } catch (e) {
    print("Upload error: $e");
    return [];
  }
}
