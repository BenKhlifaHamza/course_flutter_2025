import 'package:flutter/material.dart';

Widget containerWidget() {
  return Container(
    // color: Colors.amberAccent,
    padding: EdgeInsets.all(7.0),
    margin: EdgeInsets.all(10.0),
    alignment: Alignment.bottomCenter,
    height: 250,
    width: 300,

    decoration: BoxDecoration(
      color: Colors.blueGrey,
      borderRadius: BorderRadius.all(Radius.circular(30)),
      border: Border.all(
        color: Colors.black,
        width: 5,
        strokeAlign: BorderSide.strokeAlignInside,
        style: BorderStyle.solid,
      ),

      boxShadow: [
        BoxShadow(
          color: Colors.red,
          blurRadius: 20,
          blurStyle: BlurStyle.outer,
          spreadRadius: -4.0,
          offset: Offset(15, 15),
        ),
      ],
    ),

    child: Text(
      "Digital Bundle",
      style: TextStyle(
        color: Color(0xFFD1A5E2),
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
