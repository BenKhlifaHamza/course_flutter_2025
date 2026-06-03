import 'package:flutter/material.dart';

class SnackBarWidget extends StatefulWidget {
  const SnackBarWidget({super.key});

  @override
  State<SnackBarWidget> createState() => _SnackBarWidgetState();
}

class _SnackBarWidgetState extends State<SnackBarWidget> {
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
              ScaffoldMessenger.of(context).showSnackBar(
                snackBarAnimationStyle: AnimationStyle(
                  curve: Curves.bounceOut,
                  duration: Duration(seconds: 3),
                ),
                SnackBar(
                  margin: EdgeInsets.all(16.0),
                  behavior: SnackBarBehavior.floating,
                  actionOverflowThreshold: 0.9,
                  action: SnackBarAction(
                    label: "Open link !",
                    onPressed: () => debugPrint("Snackbar clicked !"),
                  ),
                  onVisible: () => debugPrint("Snackbar Visible !"),
                  dismissDirection: DismissDirection.startToEnd,
                  showCloseIcon: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  backgroundColor: Colors.grey,
                  duration: Duration(seconds: 1),
                  content: Text("SnackBar Succussfuly !"),
                ),
              );
            },
            child: Text("Show Snackbar !"),
          ),
        ),
      ),
    );
  }
}
