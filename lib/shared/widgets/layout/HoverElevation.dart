import 'package:flutter/material.dart';

class HoverButtton extends StatefulWidget {
  final int index;
  final Widget child;

  const HoverButtton({super.key, required this.index, required this.child});

  @override
  State createState() {
    return _HoverState();
  }
}

class _HoverState extends State<HoverButtton> {
  int? CurrentHovered;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          CurrentHovered = widget.index;
        });
      },
      onExit: (_) {
        setState(() {
          CurrentHovered = null;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        transform: CurrentHovered == widget.index
            ? Matrix4.translationValues(0, -5, 0)
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: const Color.fromARGB(0, 255, 255, 255),
          borderRadius: BorderRadius.circular(25),
          boxShadow: CurrentHovered == widget.index
              ? [BoxShadow(blurRadius: 15)]
              : [],
        ),
        child: widget.child,
      ),
    );
  }
}
