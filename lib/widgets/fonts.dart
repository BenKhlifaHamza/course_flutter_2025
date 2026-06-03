import 'package:flutter/material.dart';

Widget fonts(BuildContext context) {
  String loremText =
      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.";
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: SingleChildScrollView(
      child: Column(
        children: [
          Text(
            loremText,
            textAlign: TextAlign.justify,
            style: TextStyle(
              fontSize: 20,
              fontFamily: 'Lora',
              fontWeight: FontWeight.bold,
            ),
          ),
          Divider(),
          Text(loremText, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    ),
  );
}
