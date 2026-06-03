import 'package:flutter/material.dart';

class CheckBoxListTaileWidget extends StatefulWidget {
  const CheckBoxListTaileWidget({super.key});

  @override
  State<CheckBoxListTaileWidget> createState() =>
      _CheckBoxListTaileWidgetState();
}

class _CheckBoxListTaileWidgetState extends State<CheckBoxListTaileWidget> {
  bool? value1 = false;
  bool? value2 = false;
  bool? value3 = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckboxListTile(
          tileColor: Colors.lightGreenAccent,
          checkColor: Colors.blueAccent,
          activeColor: Colors.amber,
          title: Text("Flutter"),
          value: value1,
          onChanged: (value) {
            setState(() {
              value1 = value;
            });
          },
        ),
        CheckboxListTile(
          title: Text("React Native"),
          value: value2,
          onChanged: (value) {
            setState(() {
              value2 = value;
            });
          },
        ),
        CheckboxListTile(
          title: Text("Maui"),
          value: value3,
          onChanged: (value) {
            setState(() {
              value3 = value;
            });
          },
        ),
      ],
    );
  }
}
