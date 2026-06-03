import 'package:flutter/material.dart';

Widget cardWidget() {
  return Card(
    margin: EdgeInsets.all(15),
    color: Colors.cyanAccent,
    surfaceTintColor: Colors.black,
    shadowColor: Colors.redAccent,
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    child: SizedBox(
      height: 100,
      width: 250,
      child: Text("Hello !", textAlign: TextAlign.center),
    ),
  );
}
