import 'package:flutter/material.dart';

Widget wrapWidget() {
  return 
  Wrap(
    alignment: WrapAlignment.end,
    direction: Axis.horizontal,
    runSpacing: 25,
    verticalDirection: VerticalDirection.up,
    children: [
      Container(
        height: 100,
        width: 200,
        color: Colors.green,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        height: 100,
        width: 100,
        color: Colors.red,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        height: 100,
        width: 300,
        color: Colors.blue,
        margin: EdgeInsets.all(4.0),
      ),
      Container(
        height: 100,
        width: 100,
        color: Colors.yellow,
        margin: EdgeInsets.all(4.0),
      ),
    ],
  );
}
