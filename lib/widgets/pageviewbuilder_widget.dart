import 'package:flutter/material.dart';

Widget pageViewBuilderWidget() {
  List<String> imagesPaths = [
    "images/creme.png",
    "images/ecouteurs.png",
    "images/electrical.png",
    "images/hobbies.png",
    "images/icon_launcher.png",
    "images/men.png",
  ];
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Center(
      child: SizedBox(
        height: 600,
        width: 450,
        child:
        PageView.builder(
          physics: BouncingScrollPhysics(
            decelerationRate: ScrollDecelerationRate.fast,
          ),
          itemCount: imagesPaths.length,
          onPageChanged: (value) => debugPrint("PageIndex : $value"),
          itemBuilder: (BuildContext context, int index) {
            return Image.asset(imagesPaths[index], fit: BoxFit.cover);
          },
        ),
      ),
    ),
  );
}
