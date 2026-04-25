import 'package:flutter/material.dart';

class ContinueButton extends StatefulWidget {
  final Function() Cotinnue;

  final GlobalKey<FormState> formKey; //

  const ContinueButton({
    super.key,
    required this.Cotinnue,
    required this.formKey,
  });

  @override
  State createState() {
    return _ContinueButtonState();
  }
}

class _ContinueButtonState extends State<ContinueButton> {
  final String tit = 'Video 1';
  final String deskripsyon = 'sa se vieo 1';
  final List<String> tags = ['tag a', 'tag b', 'tag c', 'tag d'];

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // 1. onPressed dwe yon fonksyon anonim ki PA rele validate pandan build la
      onPressed: () {
        // 2. Nou rele validate() sèlman lè moun nan KLIKE
        if (widget.formKey.currentState!.validate()) {
          print('Tout bagay ok, n ap kontinye...');
          widget.Cotinnue(); // Rele fonksyon ou pase nan paramèt la
        } else {
          print('Gen erè nan fòm nan');
        }
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.purple, Colors.pink],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
          alignment: Alignment.center,
          child: const Text(
            'Continue',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
