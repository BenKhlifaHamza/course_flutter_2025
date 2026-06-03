import 'package:flutter/material.dart';

Widget columnWidget() {
  return
  Column(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text("Bonjour !"),
      Container(
        height: 50,
        width: 500,
        color: Colors.red,
        margin: EdgeInsets.all(10),
      ),
      Image.asset("images/TuniERP_Logo1.jpg"),
    ],
  );
}
