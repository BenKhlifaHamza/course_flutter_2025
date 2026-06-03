import 'package:flutter/material.dart';

Widget buttonsWidget() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        MaterialButton(
          minWidth: 200,
          height: 50,
          padding: const EdgeInsets.all(20.0),
          elevation: 20,
          highlightElevation: 0,
          color: Colors.indigoAccent,
          textColor: Colors.white,
          highlightColor: Colors.amber,
          splashColor: Colors.red,
          onPressed: () => debugPrint('OnPressed MaterialButton!'),
          onLongPress: () => debugPrint('onLongPress MaterialButton!'),
          onHighlightChanged:
              (value) => debugPrint(
                'onHighlightChanged MaterialButton : Value = $value!',
              ),
          child: Text("MaterialButton"),
        ),

        const SizedBox(height: 20, width: double.infinity),

        FloatingActionButton(
          onPressed: () => debugPrint('onPressed FloatingActionButton!'),
          backgroundColor: Colors.blueGrey,
          tooltip: "Used inside Scaffold !",
          child: const Icon(Icons.add, size: 35, color: Colors.white),
        ),

        const SizedBox(height: 20, width: double.infinity),

        TextButton(
          style: ButtonStyle(
            backgroundColor: const WidgetStatePropertyAll(Colors.green),
            foregroundColor: const WidgetStatePropertyAll(Colors.brown),
            overlayColor: const WidgetStatePropertyAll(Colors.amber),
            shadowColor: const WidgetStatePropertyAll(Colors.red),
            elevation: const WidgetStatePropertyAll(20),
            textStyle: const WidgetStatePropertyAll(
              TextStyle(
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                fontSize: 20,
                letterSpacing: 2,
              ),
            ),
          ),
          onPressed: () => debugPrint('onPressed TextButton!'),
          onLongPress: () => debugPrint('onLongPress TextButton!'),
          onFocusChange:
              (value) =>
                  debugPrint('onFocusChange TextButton!, Value : $value'),
          onHover: (value) => debugPrint('onHover TextButton!, Value : $value'),
          child: Text("TextButton"),
        ),
      ],
    ),
  );
}
