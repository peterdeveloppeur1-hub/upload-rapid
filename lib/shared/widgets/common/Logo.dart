import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Row(
      children: [
        Container(
          alignment: Alignment.center,
          width: 100,
          height: 100,
          child: Image.asset('assets/images/icons_1.png'),
        ),
        if (width >= 880)
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFF4F8CFF), Color(0xFF9C27FF)],
            ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
            child: Text(
              // <--- Retire Expanded la isit la
              Langservices.traduir('BoostTube'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}
