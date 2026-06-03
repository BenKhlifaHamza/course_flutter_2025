import 'package:flutter/material.dart';

class CheckBoxWidget extends StatefulWidget {
  const CheckBoxWidget({super.key});

  @override
  State<CheckBoxWidget> createState() => _CheckBoxWidgetState();
}

class _CheckBoxWidgetState extends State<CheckBoxWidget> {
  bool? value1 = false;
  bool? value2 = false;
  bool? value3 = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Checkbox(
              value: value1,
              onChanged: (value) {
                setState(() {
                  value1 = value;
                });
              },
            ),
            Text("Flutter"),
          ],
        ),
        Row(
          children: [
            Checkbox(
              value: value2,
              onChanged: (value) {
                setState(() {
                  value2 = value;
                });
              },
            ),
            Text("React Native"),
          ],
        ),
        Row(
          children: [
            Checkbox(
              value: value3,
              onChanged: (value) {
                setState(() {
                  value3 = value;
                });
              },
            ),
            Text("Maui"),
          ],
        ),
      ],
    );
  }
}
