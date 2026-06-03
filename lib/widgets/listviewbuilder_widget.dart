import 'package:course_flutter_2025/data/static_datat.dart';
import 'package:flutter/material.dart';

Widget listViewBuilderWidget() {
  return 
  ListView.builder(
    itemCount: employeesList.length,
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
