import 'package:flutter/material.dart';

class BottoSheetWidget extends StatefulWidget {
  const BottoSheetWidget({super.key});

  @override
  State<BottoSheetWidget> createState() => _BottoSheetWidgetState();
}

class _BottoSheetWidgetState extends State<BottoSheetWidget> {
  late GlobalKey<ScaffoldState> _scafoldKey;

  @override
  void initState() {
    _scafoldKey = GlobalKey<ScaffoldState>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scafoldKey,

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: ElevatedButton(
            onPressed: () {
              _scafoldKey.currentState!.showBottomSheet(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                sheetAnimationStyle: AnimationStyle(
                  duration: Durations.medium2,
                ),
                backgroundColor: Colors.greenAccent,
                (BuildContext context) {
                  return Container(
                    width: double.maxFinite,
                    height: 300,
                    child: Center(
                      child: Text(
                        "This Bottom Sheet!",
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
            child: Text("Show BottomSheet !"),
          ),
        ),
      ),
    );
  }
}
