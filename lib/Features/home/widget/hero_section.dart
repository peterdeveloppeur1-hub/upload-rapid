import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/Features/home/widget/hero_card.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:upload_rapid/Features/home/widget/statistic.dart';
import 'package:upload_rapid/Features/home/widget/StartButton.dart';

class Hero_section extends StatelessWidget {
  const Hero_section({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<LangProvider>();

    double width = MediaQuery.of(context).size.width;
    if (width < 900) {
      return Hero_section_mobil(context);
    } else {
      return Hero_section_deskop(context);
    }
  }

  Widget Hero_section_deskop(BuildContext context) {
    return SelectionArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 80),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- PATI GÒCH ---
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                      children: [
                        TextSpan(
                          text: Langservices.traduir('publish_fast'),
                          style: TextStyle(color: Colors.black),
                        ),
                        WidgetSpan(
                          child: ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFF3B82F6), // ble
                                Color(0xFF9333EA), // vyolèt
                              ],
                            ).createShader(bounds),
                            child: Text(
                              ' ' + Langservices.traduir("faster"),
                              style: TextStyle(
                                fontSize: 56,
                                fontWeight: FontWeight.bold,
                                color:
                                    Colors.white, // obligatwa pou shader mache
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    Langservices.traduir("compression_desc"),
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Bouton vyolèt/ble a
                  StartButton(),
                  const SizedBox(height: 80),

                  Statistic(),
                  // Liy statistik yo (San fonksyon an)
                ],
              ),
            ),
            const SizedBox(
              width: 40,
            ), // Espas ant pati gòch ak pati dwat  // --- PATI DWAT (Container ak kat yo) ---
            Expanded(flex: 4, child: HeroRightCard()),
          ],
        ),
      ),
    );
  }

  Widget Hero_section_mobil(BuildContext context) {
    return SelectionArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 80),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
                children: [
                  TextSpan(
                    text: Langservices.traduir('publish_fast'),
                    style: TextStyle(color: Colors.black),
                  ),
                  WidgetSpan(
                    child: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [
                          Color(0xFF3B82F6), // ble
                          Color(0xFF9333EA), // vyolèt
                        ],
                      ).createShader(bounds),
                      child: Text(
                        ' ' + Langservices.traduir("faster"),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // obligatwa pou shader mache
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Text(
              Langservices.traduir("compression_desc"),
              style: TextStyle(fontSize: 18, color: Colors.grey, height: 1.5),
            ),
            const SizedBox(height: 15),
            SizedBox(height: 15),
            StartButton(),
            const SizedBox(height: 25),
            Statistic(),
            const SizedBox(height: 25),
            HeroRightCard(),
          ],
        ),
      ),
    );
  }
}
