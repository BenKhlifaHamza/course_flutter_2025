import 'package:flutter/material.dart';

class MyStateFulWidget extends StatefulWidget {
  const MyStateFulWidget({super.key});

  @override
  State<MyStateFulWidget> createState() => _MyStateFulWidgetState();
}

class _MyStateFulWidgetState extends State<MyStateFulWidget> {
  int compteur = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  compteur++;
                });
              },
              icon: Icon(Icons.plus_one_outlined),
            ),
            SizedBox(height: 20, width: double.infinity),
            Text("Compter : $compteur"),
            SizedBox(height: 20, width: double.infinity),
            IconButton(
              onPressed: () {
                setState(() {
                  compteur--;
                });
              },
              icon: Icon(Icons.exposure_neg_1_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
