import 'package:flutter/material.dart';

class MobileMenu extends StatelessWidget {
  final bool isOpen;

  const MobileMenu({super.key, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: Duration(milliseconds: 400),
      curve: Curves.easeOut,
      top: isOpen ? 80 : -400,
      left: 0,
      right: 0,
      child: Material(
        elevation: 20,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        child: Container(
          height: 300,
          color: Colors.white.withOpacity(0.95),

          // 🔥 ESPAS VID (ou ap mete menu items pita)
          child: Column(
            children: [
              SizedBox(height: 20),

              Container(height: 40, width: 200, color: Colors.grey),
              SizedBox(height: 10),
              Container(height: 40, width: 200, color: Colors.grey),
              SizedBox(height: 10),
              Container(height: 40, width: 200, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
