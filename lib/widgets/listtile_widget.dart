import 'package:flutter/material.dart';

Widget listTileWidget() {
  return Card(
    margin: EdgeInsets.all(15),
    child:
    ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 9, horizontal: 7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      splashColor: Colors.transparent,
      textColor: Colors.red,
      tileColor: Colors.cyanAccent,
      isThreeLine: true,
      title: Text("Title Text"),
      subtitle: Text("Subtitle"),
      trailing: Text("Traling"),
      leading: Text("Leading"),
      onTap: () => debugPrint("onTap Worked"),
      onLongPress: () => debugPrint("onLongPress Worked"),
    ),
  );
}
