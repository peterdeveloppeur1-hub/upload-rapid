import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/widget/FeatureCard.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:upload_rapid/Features/upload/widget/video_upload_zone.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/shared/widgets/buttons/BackButton.dart';
import 'package:upload_rapid/shared/widgets/layout/PageLayout.dart';

class MyUploadPage extends StatefulWidget {
  const MyUploadPage({super.key});

  @override
  State createState() {
    return _MyUploadPageState();
  }
}

class _MyUploadPageState extends State<MyUploadPage> {
  List<Widget> get Cards => [
    FeatureCardUpload(
      icon: Icons.bolt_rounded,
      title: Langservices.traduir('local_compression'),
      subtitle: Langservices.traduir('secure_on_device_processing'),
      accentColor: Colors.blue,
      background: Colors.blue.withOpacity(0.1),
    ),
    FeatureCardUpload(
      icon: Icons.cloud_upload_rounded,
      title: Langservices.traduir('upload_optimizer'),
      subtitle: Langservices.traduir('size_reduction'),
      accentColor: Colors.purple,
      background: Colors.purple.withOpacity(0.1),
    ),
    FeatureCardUpload(
      icon: Icons.play_circle_fill,
      title: Langservices.traduir('direct_publishing'),
      subtitle: Langservices.traduir('auto_youtube_upload'),
      accentColor: Colors.red,
      background: Colors.red.withOpacity(0.1),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isMobil = width < 880;

    context.watch<LangProvider>();

    return PageLayout(
      useScroll: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment:
            MainAxisAlignment.center, // Trè enpòtan pou CustomScrollView
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: BackButtonMenu(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: SelectionArea(
              child: Column(
                children: [
                  Text(
                    Langservices.traduir('upload_video_'),
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(Langservices.traduir('auto_compression_')),
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: VideoUploadZone(),
          ),
          const SizedBox(height: 30),

          // Isit la se kle a
          isMobil
              ? Column(children: Cards)
              : Row(
                  children:
                      Cards.map(
                            (card) => Expanded(child: card),
                          ) // ✅ mete Expanded ISIT
                          .toList(),
                ),
        ],
      ),
    );
  }
}
