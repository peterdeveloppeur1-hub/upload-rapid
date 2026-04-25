import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ButtonSosyal extends StatefulWidget {
  final IconData icon;
  final int index;

  const ButtonSosyal({super.key, required this.icon, required this.index});

  @override
  State createState() => _ButtonSosyalState();
}

class _ButtonSosyalState extends State<ButtonSosyal> {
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
        child: FaIcon(
          widget.icon,
          color: isHovered ? Colors.red : Colors.white,
        ),
      ),
    );
  }
}
