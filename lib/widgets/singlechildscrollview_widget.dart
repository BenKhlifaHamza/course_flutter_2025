import 'package:flutter/material.dart';

Widget singleChildScrollViewWidget() {
  return 
  SingleChildScrollView(
    scrollDirection: Axis.vertical,
    physics: BouncingScrollPhysics(),
    child: Column(
      children: [
        Container(
          height: 750,
          width: 400,
          color: Colors.green,
          margin: EdgeInsets.all(4.0),
        ),
        Container(
          height: 750,
          width: 400,
          color: Colors.red,
          margin: EdgeInsets.all(4.0),
        ),
      ],
    ),
  );
}
