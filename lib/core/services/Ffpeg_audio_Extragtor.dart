// lib/core/services/ffmpeg_audio_extractor.dart
//
// Sèvis sa a itilize ffmpeg_wasm pou ekstrè audio (mp3 16kHz mono)
// depi yon Blob URL videyo — redwi done anvan voye bay Gemini.
//
// PRÉREQUI:
//   1. pubspec.yaml  →  ffmpeg_wasm: ^0.0.3
//   2. web/index.html <head> →
//      <script src="https://unpkg.com/@ffmpeg/ffmpeg@0.11.6/dist/ffmpeg.min.js"
//              crossorigin="anonymous"></script>
//   3. flutter run -d chrome --web-browser-flag "--enable-features=SharedArrayBuffer"
//   4. Pou deploy — ajoute nan firebase.json (oswa sèvè ou):
//      Cross-Origin-Embedder-Policy: require-corp
//      Cross-Origin-Opener-Policy: same-origin

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:typed_data';
import 'package:ffmpeg_wasm/ffmpeg_wasm.dart';
import 'package:flutter/foundation.dart';

class FfmpegAudioExtractor {
  static FFmpeg? _ffmpeg;
  static bool _isLoaded = false;

  /// Chaje ffmpeg yon sèl fwa — reutilize menm instance
  static Future<void> _ensureLoaded() async {
    if (_isLoaded && _ffmpeg != null) return;

    _ffmpeg = createFFmpeg(
      CreateFFmpegParam(
        log: false, // mete true si ou vle wè log ffmpeg nan console
        corePath: 'https://unpkg.com/@ffmpeg/core@0.11.0/dist/ffmpeg-core.js',
      ),
    );

    await _ffmpeg!.load();
    _isLoaded = true;
    debugPrint('[FfmpegAudioExtractor] ffmpeg chaje avèk siksè.');
  }

  /// Ekstrè audio depi Blob URL videyo a
  /// Retounen [Uint8List] bytes mp3 16kHz mono (piti, bon pou Gemini)
  /// Lanse [Exception] si ffmpeg echwe
  static Future<Uint8List> extractAudio(String blobUrl) async {
    await _ensureLoaded();

    const inputFile = 'input_video.mp4';
    const outputFile = 'output_audio.mp3';

    try {
      // 1. Li bytes Blob URL la dirèkteman via ffmpeg_wasm fetchFile
      debugPrint('[FfmpegAudioExtractor] Ap li videyo a...');
      final Uint8List videoBytes = await fetchFile(blobUrl);

      // 2. Ekri videyo a nan memwa ffmpeg (MEMFS)
      _ffmpeg!.writeFile(inputFile, videoBytes);

      // 3. Ekstrè audio — 16kHz mono mp3 (minimòm pou Gemini ka konprann)
      debugPrint('[FfmpegAudioExtractor] Ap ekstrè audio...');
      await _ffmpeg!.runCommand(
        '-i $inputFile '
        '-vn ' // pa okenn video
        '-ar 16000 ' // 16kHz — ase pou transcription
        '-ac 1 ' // mono — redwi gwosè
        '-b:a 32k ' // 32kbps — trè piti, bon kalite pou vwa
        '$outputFile',
      );

      // 4. Li rezilta audio a
      final Uint8List audioBytes = _ffmpeg!.readFile(outputFile);
      debugPrint(
        '[FfmpegAudioExtractor] Audio ekstrè: ${(audioBytes.lengthInBytes / 1024).toStringAsFixed(1)} KB',
      );

      return audioBytes;
    } finally {
      // 5. Netwaye fichye tanporè yo nan MEMFS — libere memwa
      try {
        _ffmpeg!.unlink(inputFile);
      } catch (_) {}
      try {
        _ffmpeg!.unlink(outputFile);
      } catch (_) {}
    }
  }

  /// Libere ffmpeg instance nèt (rele si ou vle netwaye memwa konplètman)
  static void dispose() {
    try {
      _ffmpeg?.exit();
    } catch (_) {}
    _ffmpeg = null;
    _isLoaded = false;
  }
}
