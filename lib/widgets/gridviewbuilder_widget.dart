import 'package:course_flutter_2025/data/static_datat.dart';
import 'package:flutter/material.dart';

Widget gridviewbuilderWidget() {
  return GridView.builder(
    itemCount: containersList.length,
    scrollDirection: Axis.horizontal,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 5,
      childAspectRatio: 0.5,
      mainAxisExtent: 100, //Enforcing the height.
    ),
    itemBuilder: (BuildContext context, int index) {
      return containersList[index];
    },
  );
}
