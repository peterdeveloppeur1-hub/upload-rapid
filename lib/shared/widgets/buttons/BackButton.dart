import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class BackButtonMenu extends StatefulWidget {
  const BackButtonMenu({super.key});

  @override
  State createState() {
    return _BackButtonState();
  }
}

class _BackButtonState extends State<BackButtonMenu> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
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
      child: GestureDetector(
        onTap: () {
          context.go('/');
        },
        child: Row(
          children: [
            Icon(
              Icons.arrow_back,
              color: isHovered ? Colors.blue : Colors.grey,
            ),
            const SizedBox(width: 5),
            Text(
              Langservices.traduir('back_home'),
              style: TextStyle(
                color: isHovered ? Colors.blue : Colors.grey,
                backgroundColor: Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
