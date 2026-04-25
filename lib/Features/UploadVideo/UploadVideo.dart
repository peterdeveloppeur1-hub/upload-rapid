import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

class YouTubeUploadService {
  final supabase = Supabase.instance.client;

  Future<String?> uploadVideo({
    required File videoFile,
    required String title,
    required String description,
    required List<String> tags,
    required String privacyStatus, // public / private / unlisted
    File? thumbnailFile,
  }) async {
    try {
      final session = supabase.auth.currentSession;
      final accessToken = session?.providerToken;

      if (accessToken == null) {
        throw Exception("User pa konekte ak YouTube");
      }

      // 🔥 STEP 1: INIT UPLOAD
      final initUri = Uri.parse(
        "https://www.googleapis.com/upload/youtube/v3/videos?part=snippet,status&uploadType=resumable",
      );

      final initResponse = await http.post(
        initUri,
        headers: {
          "Authorization": "Bearer $accessToken",
          "Content-Type": "application/json; charset=UTF-8",
        },
        body: jsonEncode({
          "snippet": {
            "title": title,
            "description": description,
            "tags": tags,
            "categoryId": "22",
          },
          "status": {"privacyStatus": privacyStatus},
        }),
      );

      if (initResponse.statusCode != 200) {
        throw Exception("Init upload echwe");
      }

      final uploadUrl = initResponse.headers['location'];

      if (uploadUrl == null) {
        throw Exception("Upload URL pa jwenn");
      }

      // 🔥 STEP 2: UPLOAD VIDEO
      final videoBytes = await videoFile.readAsBytes();

      final uploadResponse = await http.put(
        Uri.parse(uploadUrl),
        headers: {
          "Authorization": "Bearer $accessToken",
          "Content-Type": "video/*",
        },
        body: videoBytes,
      );

      if (uploadResponse.statusCode != 200 &&
          uploadResponse.statusCode != 201) {
        throw Exception("Upload video echwe");
      }

      final responseData = jsonDecode(uploadResponse.body);
      final videoId = responseData['id'];

      print("✅ Video upload: $videoId");

      // 🔥 STEP 3: UPLOAD THUMBNAIL (si genyen)
      if (thumbnailFile != null) {
        await _uploadThumbnail(
          accessToken: accessToken,
          videoId: videoId,
          thumbnailFile: thumbnailFile,
        );
      }

      return videoId;
    } catch (e) {
      print("❌ ERROR: $e");
      return null;
    }
  }

  // 🔥 MINIATI
  Future<void> _uploadThumbnail({
    required String accessToken,
    required String videoId,
    required File thumbnailFile,
  }) async {
    final uri = Uri.parse(
      "https://www.googleapis.com/upload/youtube/v3/thumbnails/set?videoId=$videoId",
    );

    final bytes = await thumbnailFile.readAsBytes();

    final response = await http.post(
      uri,
      headers: {
        "Authorization": "Bearer $accessToken",
        "Content-Type": "image/jpeg",
      },
      body: bytes,
    );

    if (response.statusCode != 200) {
      throw Exception("Miniati echwe");
    }

    print("🖼️ Thumbnail OK");
  }
}
