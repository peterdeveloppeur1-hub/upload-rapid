import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upload_rapid/shared/widgets/layout/HoverElevation.dart';

class GradientButtton extends StatefulWidget {
  final String tit;
  final IconData? icon;

  const GradientButtton({super.key, required this.tit, this.icon});

  @override
  State createState() {
    return _GradintState();
  }
}

class _GradintState extends State<GradientButtton> {
  @override
  Widget build(BuildContext context) {
    return HoverButtton(
      index: 0,
      child: ElevatedButton(
        onPressed: () {
          context.go('/upload-guard');
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets
              .zero, // Nou retire padding la pou gradyan an pran tout plas la
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            // Isit la ou defini gradyan an
            gradient: const LinearGradient(
              colors: [Colors.blue, Colors.purple],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) Icon(widget.icon, color: Colors.white),
                if (widget.icon != null) SizedBox(width: 10),
                Text(
                  widget.tit,
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
