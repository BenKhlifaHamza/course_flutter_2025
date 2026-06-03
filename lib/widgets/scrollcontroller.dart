import 'package:flutter/material.dart';
import 'dart:math';

class MyScrollController extends StatefulWidget {
  const MyScrollController({super.key});

  @override
  State<MyScrollController> createState() => _MyScrollControllerState();
}

class _MyScrollControllerState extends State<MyScrollController> {
  late ScrollController _scrollController;
  late Random random;

  @override
  void initState() {
    random = Random();
    _scrollController = ScrollController();

    _scrollController.addListener(
      () => debugPrint("${_scrollController.offset}"),
    );

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      controller: _scrollController,
      itemCount: 100,
      itemBuilder: (context, index) {
        final randomRed = random.nextInt(256);
        final randomBlue = random.nextInt(256);
        final randomGreen = random.nextInt(256);
        return Container(
          height: 100,
          alignment: Alignment.center,
          color: Color.fromRGBO(randomRed, randomGreen, randomBlue, 1),
          child: Text("$index", style: TextStyle(fontSize: 30)),
        );
      },
    );
  }
}
