import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class DeconnectPorpup extends StatelessWidget {
  const DeconnectPorpup({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // Sa a se kle a: li limite lajè a sou PC, men sou telefòn l ap adapte l
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      content: Container(
        // Nou di l pa janm depase 400, men li mèt pi piti si ekran an piti
        constraints: const BoxConstraints(maxWidth: 400),
        width: MediaQuery.of(
          context,
        ).size.width, // Li pran lajè ekran an pa defo
        child: ListView(
          shrinkWrap: true,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red.withOpacity(0.1),
                ),
                child: const Icon(Icons.logout, color: Colors.red, size: 30),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              Langservices.traduir('logout_title'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              Langservices.traduir('logout_message'),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      actionsAlignment: MainAxisAlignment.spaceAround,
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(Langservices.traduir('btn_cancel')),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          child: Text(Langservices.traduir('logout')),
        ),
      ],
    );
  }
}
