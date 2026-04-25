import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class Buildbutton extends StatefulWidget {
  final String tit;
  final int index;
  final IconData icon;
  final Color color;

  const Buildbutton({
    super.key,
    required this.tit,
    required this.index,
    required this.icon,
    required this.color,
  });

  @override
  State createState() {
    return _BuildButtonState();
  }
}

class _BuildButtonState extends State<Buildbutton> {
  final List items = ['/', '/auth/Login'];

  int? HoveredIndex;

  int isSelectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          HoveredIndex = widget.index;
        });
      },
      onExit: (_) {
        setState(() {
          HoveredIndex = null;
        });
      },
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          context.go(items[widget.index]);
        },
        child: Row(
          children: [
            Icon(
              widget.icon,
              color: HoveredIndex == widget.index ? Colors.blue : widget.color,
            ),
            const SizedBox(width: 5),
            Text(
              widget.tit,
              style: TextStyle(
                fontSize: 15,
                color: HoveredIndex == widget.index
                    ? Colors.blue
                    : widget.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
