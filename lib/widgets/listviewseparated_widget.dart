import 'package:course_flutter_2025/data/static_datat.dart';
import 'package:flutter/material.dart';

Widget listViewSeparatedWidget() {
  return
  ListView.separated(
    itemCount: employeesList.length,
    separatorBuilder: (BuildContext context, int index) {
      return Divider(
        color: Colors.red,
        height: 2,
        endIndent: 10,
        indent: 10,
        thickness: 0.5,
      );
    },
    itemBuilder: (BuildContext context, int index) {
      return Container(
        height: 100,
        width: 250,
        alignment: Alignment.center,
        margin: EdgeInsets.all(5),
        child: Text(
          "${employeesList[index]['email']}",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      );
    },
  );
}
