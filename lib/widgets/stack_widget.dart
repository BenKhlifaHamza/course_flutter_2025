import 'package:flutter/material.dart';

Widget stackWidget() {
  return Stack(
    alignment: Alignment.center,
    clipBehavior: Clip.none,
    children: [
      ColoredBox(color: Colors.red, child: SizedBox(height: 250, width: 250)),
      ColoredBox(color: Colors.green, child: SizedBox(height: 200, width: 200)),
      ColoredBox(color: Colors.blue, child: SizedBox(height: 150, width: 150)),
      Positioned(
        left: 10,
        right: 10,
        child: ColoredBox(
          color: Colors.yellow,
          child: SizedBox(height: 10, width: 10),
        ),
      ),
      Positioned(
        bottom: -25,
        right: -25,
        child: ColoredBox(
          color: Colors.brown,
          child: SizedBox(height: 50, width: 50),
        ),
      ),

      Positioned(
        left: 35,
        bottom: 25,
        child: Text("Bonjour !", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    ],
  );
}
