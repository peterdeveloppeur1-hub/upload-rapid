import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AnnileButton extends StatelessWidget {
  const AnnileButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        context.pop(context);
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
      child: Ink(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(25)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
          alignment: Alignment.center,
          child: const Text(
            'AnnileButton',
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
