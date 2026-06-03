import 'package:flutter/material.dart';

PreferredSizeWidget? appBarWidget() {
  return AppBar(
    title: Text("Course Flutter"),
    titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
    centerTitle: true,
    // backgroundColor: Colors.indigoAccent,
    foregroundColor: Colors.white,
    shadowColor: Colors.black,
    elevation: 5,
    // leading: Icon(Icons.label_important_rounded),
    actions: [
      IconButton(
        onPressed: () => debugPrint("Action 1"),
        icon: Icon(Icons.open_in_new_rounded),
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      IconButton(
        onPressed: () => debugPrint("Action 2"),
        icon: Icon(Icons.thumb_down_outlined),
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
    ],
  );
}
