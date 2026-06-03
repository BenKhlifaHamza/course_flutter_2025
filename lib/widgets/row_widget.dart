import 'package:flutter/material.dart';

Widget rowWidget() {
  return
  Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text("Hello !"),
      Container(
        height: 500,
        width: 50,
        color: Colors.red,
        margin: EdgeInsets.all(10),
      ),
      Container(
        height: 500,
        width: 50,
        color: Colors.green,
        margin: EdgeInsets.all(10),
      ),
    ],
  );
}
