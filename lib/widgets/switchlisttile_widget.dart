import 'package:flutter/material.dart';

class SwitchListTileWidget extends StatefulWidget {
  const SwitchListTileWidget({super.key});

  @override
  State<SwitchListTileWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchListTileWidget> {
  bool status = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child:
      SwitchListTile(
        title: Text("Title"),
        subtitle: Text("SubTitle"),
        secondary: Icon(Icons.edit),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        contentPadding: EdgeInsets.all(5.0),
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
      ),
    );
  }
}
