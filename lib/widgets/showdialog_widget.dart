import 'package:flutter/material.dart';

Widget dialogWidget(BuildContext context) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            showDialog(
              barrierColor: Colors.black87,
              context: context,
              builder: (context) {
                return
                AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Text("Warning"),
                  content: Text("Are you sure ?"),
                  actions: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: Icon(
                        Icons.cancel_presentation_outlined,
                        color: Colors.red,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        debugPrint("Valid !");
                      },
                      icon: Icon(Icons.check_box_outlined, color: Colors.green),
                    ),
                  ],
                );
              },
            );
          },
          child: Text("Show Dialog"),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}
