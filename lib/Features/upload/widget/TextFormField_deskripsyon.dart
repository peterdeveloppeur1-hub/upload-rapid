import 'package:flutter/material.dart';

class MyDeskripsyonWidget extends StatefulWidget {
  final TextEditingController controller; // A
  const MyDeskripsyonWidget({super.key, required this.controller});

  @override
  State<MyDeskripsyonWidget> createState() => _DeskripsyonState();
}

class _DeskripsyonState extends State<MyDeskripsyonWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: 500,
      // 1. Mete maxLines a null pou l ka grandi selon tèks la
      maxLines: null,
      // 2. Mete yon wotè minimòm pou l sanble ak yon zòn deskripsyon
      minLines: 5,
      // 3. Di klavye a se plizyè liy w ap ekri
      keyboardType: TextInputType.multiline,
      decoration: InputDecoration(
        hintText: 'Antre deskripsyon videyo a...',
        alignLabelWithHint: true, // Pou tèks la kòmanse anlè nèt
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
        ),
      ),
      controller: widget.controller,
    );
  }
}
