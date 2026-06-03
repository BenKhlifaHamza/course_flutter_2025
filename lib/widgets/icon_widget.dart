import 'package:flutter/material.dart';

Widget iconWidget() {
  return Center(
    child: Icon(
      Icons.abc_rounded,
      size: 100,
      color: Colors.purple,
      shadows: [
        BoxShadow(offset: Offset(10, 10), color: Colors.black26, blurRadius: 7),
      ],
    ),
  );
}
