import 'package:flutter/material.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/shared/widgets/buttons/BackButton.dart';
import 'package:upload_rapid/shared/widgets/layout/PageLayout.dart';
import 'package:upload_rapid/Features/auth/widget/CardButtons.dart';

class MyLoginPage extends StatefulWidget {
  const MyLoginPage({super.key});

  @override
  State createState() {
    return _MyLoginPageState();
  }
}

class _MyLoginPageState extends State<MyLoginPage> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    context.watch<LangProvider>();

    return PageLayout(
      useScroll: true,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: BackButtonMenu(),
          ),
          Row(
            children: [
              if (width > 900)
                Expanded(
                  child: SelectionArea(
                    child: Text(
                      Langservices.traduir('youtube_slogan'),
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              CardButtons(),
            ],
          ),
        ],
      ),
    );
  }
}
