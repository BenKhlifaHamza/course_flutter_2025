import 'package:flutter/material.dart';

class RadioListTileWidget extends StatefulWidget {
  const RadioListTileWidget({super.key});

  @override
  State<RadioListTileWidget> createState() => _RadioListTileWidgetState();
}

class _RadioListTileWidgetState extends State<RadioListTileWidget> {
  String? country;
  @override
  Widget build(BuildContext context) {
    return
    RadioGroup<String>(
      groupValue: country,
      onChanged: (value) {
        setState(() {
          country = value!;
        });
      },
      child: Column(
        children: [
          RadioListTile<String>(
            title: const Text("Tunis"),
            contentPadding: const EdgeInsets.all(5.0),
            activeColor: Colors.green,
            hoverColor: Colors.black,
            tileColor: Colors.indigoAccent,
            value: "tun",
          ),

          RadioListTile<String>(title: const Text("Liby"), value: "lib"),

          RadioListTile<String>(title: const Text("Algerie"), value: "alg"),
        ],
      ),
    );
  }
}
