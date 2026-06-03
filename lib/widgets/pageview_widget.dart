import 'package:flutter/material.dart';

Widget pageViewWidget() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Center(
      child: SizedBox(
        height: 600,
        width: 450,
        child:
        PageView(
          onPageChanged: (value) => debugPrint("PageIndex : $value"),
          children: [
            Image.asset("images/TuniERP_Logo1.jpg", fit: BoxFit.cover),
            Image.asset("images/creme.png", fit: BoxFit.cover),
            Image.asset("images/refrigerateur.png", fit: BoxFit.cover),
          ],
        ),
      ),
    ),
  );
}
