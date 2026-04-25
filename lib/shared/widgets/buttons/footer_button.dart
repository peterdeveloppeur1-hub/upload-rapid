import 'package:flutter/material.dart';

class FooterButton extends StatefulWidget {
  final String tit;
  final int index;

  const FooterButton({super.key, required this.tit, required this.index});

  @override
  State createState() => _ButtonState();
}

class _ButtonState extends State<FooterButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          isHovered = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovered = false;
        });
      },
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {},
        child: Text(
          widget.tit,
          style: TextStyle(color: isHovered ? Colors.blue : Colors.white),
        ),
      ),
    );
  }
}
