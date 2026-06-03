import 'package:flutter/material.dart';

Widget expandedWidget() {
  return
  Row(
    children: [
      Expanded(
        flex: 2,
        child: ColoredBox(color: Colors.red,
        child: SizedBox(height: 100)),
      ),
      Expanded(
        flex: 3,
        child: ColoredBox(color: Colors.green,
        child: SizedBox(height: 100)),
      ),
      Expanded(
        child: ColoredBox(color: Colors.blue,
        child: SizedBox(height: 100)),
      ),
    ],
  );
}
