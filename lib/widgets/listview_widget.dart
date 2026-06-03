import 'package:flutter/material.dart';

Widget listViewWidget() {
  return ListView(
    scrollDirection: Axis.horizontal,
    // physics: NeverScrollableScrollPhysics(), // Disables scrolling when a ListView is nested inside another ListView.
    // shrinkWrap: true, // Makes the ListView adapt its height to its content when placed inside a Column or a SingleChildScrollView.
    children: [
      Container(
        width: 250,
        color: Colors.lightGreenAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        width: 250,
        color: Colors.redAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        width: 250,
        color: Colors.lightBlueAccent,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        width: 250,
        color: Colors.yellowAccent,
        margin: EdgeInsets.all(4.0),
      ),
    ],
  );
}
