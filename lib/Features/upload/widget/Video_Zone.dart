import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerZone extends StatefulWidget {
  // FIX: resevwa blobUrl kòm String dirèkteman — pa PlatformFile
  final String blobUrl;
  const VideoPlayerZone({super.key, required this.blobUrl});

  @override
  State<VideoPlayerZone> createState() => _VideoPlayerZoneState();
}

class _VideoPlayerZoneState extends State<VideoPlayerZone> {
  VideoPlayerController? _controller;
  Future<void>? _initializeVideoPlayerFuture;
  bool _hasError = false;
  bool _wasPlaying = false;

  @override
  void initState() {
    super.initState();
    _initController();
  }

  void _initController() {
    try {
      // Blob URL dirèkteman — pa gen aksè a .path ditou
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.blobUrl));

      _initializeVideoPlayerFuture = _controller!
          .initialize()
          .then((_) {
            if (mounted) setState(() {});
          })
          .catchError((error) {
            debugPrint("Erè Inisyalizasyon VideoPlayer: $error");
            if (mounted) setState(() => _hasError = true);
          });

      _controller!.addListener(_videoListener);
    } catch (e) {
      debugPrint("Erè nan kreyasyon controller: $e");
      if (mounted) setState(() => _hasError = true);
    }
  }

  void _videoListener() {
    if (!mounted || _controller == null) return;
    final isPlaying = _controller!.value.isPlaying;
    if (isPlaying != _wasPlaying) {
      _wasPlaying = isPlaying;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(_videoListener);
    _controller?.pause();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Text(
            "Fichye pa valab oswa fòma a pa sipòte.",
            style: TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Container(
      constraints: const BoxConstraints(maxHeight: 400),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: _controller == null
          ? const Center(
              child: Text(
                "Fichye pa valab",
                style: TextStyle(color: Colors.white),
              ),
            )
          : FutureBuilder(
              future: _initializeVideoPlayerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done &&
                    _controller!.value.isInitialized) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: AspectRatio(
                          aspectRatio: _controller!.value.aspectRatio,
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              VideoPlayer(_controller!),
                              _buildProgressIndicator(),
                            ],
                          ),
                        ),
                      ),
                      _buildBottomBar(),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        "Erè lekti: Videyo a ka twò lou oswa fòma a pa sipòte.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  );
                } else {
                  return const SizedBox(
                    height: 200,
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.purple),
                    ),
                  );
                }
              },
            ),
    );
  }

  Widget _buildProgressIndicator() {
    return VideoProgressIndicator(
      _controller!,
      allowScrubbing: true,
      colors: const VideoProgressColors(
        playedColor: Colors.purple,
        bufferedColor: Colors.white24,
        backgroundColor: Colors.transparent,
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      height: 50,
      color: const Color(0xFF1E1E1E),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                _controller!.value.isPlaying
                    ? _controller!.pause()
                    : _controller!.play();
              });
            },
          ),
          Text(
            "${_formatDuration(_controller!.value.position)} / ${_formatDuration(_controller!.value.duration)}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'monospace',
            ),
          ),
          const Spacer(),
          const Icon(Icons.settings, color: Colors.white70, size: 20),
        ],
      ),
    );
  }

  String _formatDuration(Duration d) {
    String minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    String seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }
}
