import 'package:flutter/material.dart';

Widget popUpMenuButtoonWidget() {
  return
  
  Center(
    child:
    PopupMenuButton(
      padding: EdgeInsets.symmetric(horizontal: 16),
      color: Colors.indigo,
      iconColor: Colors.red,
      onOpened: () => debugPrint("Pop Up Opened!"),
      onCanceled: () => debugPrint("Pop Up Canceled!"),
      onSelected: (value) => debugPrint(value),
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem(
            padding: EdgeInsets.symmetric(horizontal: 32),
            labelTextStyle: WidgetStatePropertyAll(
              TextStyle(color: Colors.white),
            ),
            value: "one",
            onTap: () => debugPrint("Item One"),
            child: Text("Item 1"),
          ),
          PopupMenuItem(
            value: "tow",
            onTap: () => debugPrint("Item tow"),
            child: Text("Item 2", style: TextStyle(color: Colors.white)),
          ),];},),
          
  );


}
