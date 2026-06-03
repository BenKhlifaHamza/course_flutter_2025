import 'package:flutter/material.dart';

class SwitchWidget extends StatefulWidget {
  const SwitchWidget({super.key});

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  bool status = true;

  @override
  Widget build(BuildContext context) {
    return
    Switch(
      padding: EdgeInsets.all(8.0),
      activeThumbColor: Colors.black,
      activeTrackColor: Colors.greenAccent,
      inactiveTrackColor: Colors.orange,
      inactiveThumbColor: Colors.red,

      value: status,
      onChanged: (value) {
        setState(() {
          status = value;
        });
      },
    );
  }
}
