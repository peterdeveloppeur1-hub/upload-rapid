// lib/core/services/gemini_seo_service.dart
//
// Sèvis sa a:
//   1. Resevwa audio bytes (ekstrè pa FfmpegAudioExtractor)
//   2. Voye yo bay Gemini 2.5 Flash kòm base64
//   3. Retounen SeoResult { titre, description, tags }
//   4. Lanse NoVoiceException si pa gen vwa (ak mesaj nan lang audio a)

import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

// ============================================================
// MODÈL REZILTA
// ============================================================
class SeoResult {
  final String titre;
  final String description;
  final List<String> tags;

  SeoResult({
    required this.titre,
    required this.description,
    required this.tags,
  });

  /// Parse repons JSON Gemini
  factory SeoResult.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];
    List<String> tagList = [];

    if (rawTags is List) {
      tagList = rawTags.map((e) => e.toString().trim()).toList();
    } else if (rawTags is String) {
      // Gemini ka retounen tags kòm string separe pa vigil
      tagList = rawTags
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }

    return SeoResult(
      titre: (json['titre'] ?? '').toString().trim(),
      description: (json['description'] ?? '').toString().trim(),
      tags: tagList,
    );
  }

  Map<String, dynamic> toJson() => {
    'titre': titre,
    'description': description,
    'tags': tags,
  };
}

// ============================================================
// ERÈ ESPESYAL
// ============================================================

/// Lanse lè Gemini detekte pa gen vwa nan audio a.
/// [messageInAudioLanguage] = mesaj Gemini jenere nan lang audio a
class NoVoiceException implements Exception {
  final String messageInAudioLanguage;
  NoVoiceException(this.messageInAudioLanguage);
}

/// Lòt erè Gemini
class GeminiSeoException implements Exception {
  final String message;
  GeminiSeoException(this.message);
  @override
  String toString() => 'GeminiSeoException: $message';
}

// ============================================================
// SÈVIS PRENSIPAL
// ============================================================
class GeminiSeoService {
  // ← RANPLASE AK KLE GEMINI OU A
  static const String _apiKey = 'TON_API_KEY_ICI';
  static const String _model = 'gemini-2.5-flash-preview-04-17';

  // Limit ofisyèl YouTube
  static const int _maxTitleChars = 100; // titl max YouTube
  static const int _maxDescChars = 5000; // deskripsyon max YouTube
  static const int _maxTagCount = 15; // kantite tags rezonab
  static const int _maxTagsTotalChars = 500; // total tags max YouTube

  /// Pwen antre prensipal.
  ///
  /// [audioBytes] : bytes mp3 audio (soti nan FfmpegAudioExtractor)
  /// Retounen [SeoResult] si siksè.
  /// Lanse [NoVoiceException] si pa gen vwa.
  /// Lanse [GeminiSeoException] pou tout lòt erè.
  static Future<SeoResult> generateSeoFromAudio({
    required Uint8List audioBytes,
  }) async {
    try {
      final String base64Audio = base64Encode(audioBytes);

      final Map<String, dynamic> requestBody = {
        'contents': [
          {
            'parts': [
              {
                'inline_data': {
                  'mime_type': 'audio/mpeg', // mp3 soti nan ffmpeg
                  'data': base64Audio,
                },
              },
              {'text': _buildPrompt()},
            ],
          },
        ],
        'generationConfig': {
          'temperature': 0.7,
          'maxOutputTokens': 1024,
          'responseMimeType': 'application/json',
        },
      };

      final response = await http.post(
        Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode != 200) {
        throw GeminiSeoException(
          'Gemini API erè ${response.statusCode}: ${response.body}',
        );
      }

      return _parseResponse(response.body);
    } on NoVoiceException {
      rethrow;
    } on GeminiSeoException {
      rethrow;
    } catch (e) {
      throw GeminiSeoException('Erè inatandi: $e');
    }
  }

  // ----------------------------------------------------------
  // PROMPT — di Gemini egzakteman sa pou fè
  // ----------------------------------------------------------
  static String _buildPrompt() =>
      '''
You are an expert YouTube SEO specialist. Analyze the audio content and generate optimized metadata.

STRICT RULES:
1. Automatically detect the spoken language in the audio.
2. Generate title, description, and tags in the SAME language as the audio.
3. Title: maximum $_maxTitleChars characters. Compelling, keyword-rich, click-worthy.
4. Description: maximum $_maxDescChars characters. Natural keyword integration. Add relevant hashtags at the end.
5. Tags: maximum $_maxTagCount tags, separated by commas. Total characters across all tags must not exceed $_maxTagsTotalChars characters.
6. If NO human voice is detected (silence, music only, ambient noise, etc.), respond with:
   {"error":"no_voice","message":"<write a clear message in the detected audio language explaining no voice was found and SEO cannot be generated>"}

Respond ONLY with a valid JSON object, no markdown, no backticks, no explanation:
{"titre":"...","description":"...","tags":["tag1","tag2","tag3"]}
''';

  // ----------------------------------------------------------
  // PARSE REPONS GEMINI
  // ----------------------------------------------------------
  static SeoResult _parseResponse(String responseBody) {
    final Map<String, dynamic> json = jsonDecode(responseBody);

    final candidates = json['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw GeminiSeoException('Gemini pa retounen okenn repons.');
    }

    final parts = candidates[0]['content']['parts'] as List?;
    if (parts == null || parts.isEmpty) {
      throw GeminiSeoException('Repons Gemini vid.');
    }

    final rawText = (parts[0]['text'] as String? ?? '')
        .replaceAll('```json', '')
        .replaceAll('```', '')
        .trim();

    final Map<String, dynamic> parsed = jsonDecode(rawText);

    // Verifye erè "no_voice"
    if (parsed['error'] == 'no_voice') {
      final String msg = parsed['message'] ?? 'Pa gen vwa nan videyo a.';
      throw NoVoiceException(msg);
    }

    return SeoResult.fromJson(parsed);
  }
}
