import 'package:flutter/material.dart';

Widget gridviewWidget() {
  return GridView(
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 2,
      // mainAxisExtent: 100, //Enforcing the height.
    ),
    children: [
      Container(
        width: 250,
        color: Colors.lightBlueAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.black, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.yellowAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.brown, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.redAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.amber, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.lightGreenAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        width: 250,
        color: Colors.lightBlueAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.black, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.yellowAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.brown, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.redAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.amber, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.lightGreenAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        width: 250,
        color: Colors.lightBlueAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.black, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.yellowAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.brown, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.redAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(width: 250, color: Colors.amber, margin: EdgeInsets.all(4.0)),
      Container(
        width: 250,
        color: Colors.lightGreenAccent,
        margin: EdgeInsets.all(4.0),
      ),
    ],
  );
}
