import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class Statistic extends StatelessWidget {
  const Statistic({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<LangProvider>();

    double width = MediaQuery.of(context).size.width;

    if (width < 880) {
      return Statistic_mobil();
    } else {
      return Statistic_deskop();
    }
  }

  Widget Statistic_mobil() {
    return Column(
      children: [
        // Stat 1
        BackGround(
          Colors.blue.withOpacity(0.1),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "50%",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                Langservices.traduir('speed'),
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        // Stat 2
        BackGround(
          Colors.purple.withOpacity(0.1),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "100%",
                style: TextStyle(
                  color: Colors.purple,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                Langservices.traduir("secure"),
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        // Stat 3
        BackGround(
          Colors.blue.withOpacity(0.1),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Local',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                Langservices.traduir("local"),
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget Statistic_deskop() {
    return Row(
      children: [
        // Stat 1
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "50%",
              style: TextStyle(
                fontSize: 30,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              Langservices.traduir('speed'),
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(width: 40),
        // Stat 2
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "100%",
              style: TextStyle(
                color: Colors.purple,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              Langservices.traduir("secure"),
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(width: 40),
        // Stat 3
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Local',
              style: TextStyle(
                color: Colors.blue,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              Langservices.traduir("local"),
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget BackGround(Color color, Widget child) {
    return Container(
      width: 250,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
      alignment: Alignment.center,
    );
  }
}
