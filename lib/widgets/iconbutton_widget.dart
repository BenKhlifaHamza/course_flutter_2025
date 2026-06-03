import 'package:flutter/material.dart';

Widget iconButtonWidget() {
  return Center(
    child: IconButton(
      iconSize: 100,
      color: Colors.blueGrey,
      // highlightColor: Colors.transparent,
      onPressed: () {
        debugPrint("Inside IconButton !");
      },
      icon: Icon(
        Icons.ads_click_outlined,
        shadows: [
          BoxShadow(
            offset: Offset(10, 10),
            color: Colors.indigo,
            blurRadius: 7,
          ),
        ],
      ),
    ),
  );
}
