import 'package:flutter/material.dart';

class RadioWidget extends StatefulWidget {
  const RadioWidget({super.key});

  @override
  State<RadioWidget> createState() => _RadioWidgetState();
}

class _RadioWidgetState extends State<RadioWidget> {
  String? country;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RadioGroup<String>(
          groupValue: country,
          onChanged: (value) {
            setState(() {
              country = value!;
            });
          },
          child: Container(height: 150, width: 300, color: Colors.purple),
        ),
      ],
    );
  }
}
