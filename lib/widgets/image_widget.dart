import 'package:flutter/material.dart';

Widget imageWidget() {
  return Image.network(
    'https://cdn.pixabay.com/photo/2025/05/28/11/21/peony-9627222_1280.jpg',
    height: 480,
    width: 200,
    fit: BoxFit.contain,
    repeat: ImageRepeat.repeatY,
    alignment: Alignment.bottomCenter,
  );
}
