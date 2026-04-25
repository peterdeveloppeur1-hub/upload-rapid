import 'package:flutter/material.dart';

class MyTitleWidget extends StatefulWidget {
  final TextEditingController controller; // A
  const MyTitleWidget({super.key, required this.controller});

  @override
  State createState() {
    return _TitleState();
  }
}

class _TitleState extends State<MyTitleWidget> {
  @override
  void initState() {
    super.initState();
    // Sa ap fè widget la rebati chak fwa moun nan tape yon lèt
    // pou bouton "X" la ka parèt oswa disparèt
    widget.controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: 100,
      onChanged: (value) {
        setState(() {});
      },
      decoration: InputDecoration(
        suffixIcon: widget.controller.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  setState(() {
                    widget.controller.clear();
                  });
                },
                icon: Icon(Icons.close),
              ),
        hintText: 'antre tit',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0), // Reyon an
          borderSide: BorderSide(color: Colors.blue, width: 1.0),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: Colors.red, width: 1.0),
        ),
      ),

      controller: widget.controller,
      validator: (value) => value!.isEmpty ? 'tit obligatwa ' : null,
      // onSaved: (value) => widget.title = value!,
    );
  }
}
