import 'package:flutter/material.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  State<BottomNavigationBarWidget> createState() =>
      _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  int selectedIndex = 0;

  List<Widget> widgetsList = [
    SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: ColoredBox(color: Colors.red),
    ),
    SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: ColoredBox(color: Colors.blue),
    ),
    SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: ColoredBox(color: Colors.green),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        backgroundColor: Colors.brown,
        showSelectedLabels: false,
        selectedItemColor: Colors.lightGreen,
        selectedIconTheme: IconThemeData(size: 35),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favorite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
        onTap:
            (value) => setState(() {
              selectedIndex = value;
            }),
      ),
      body: widgetsList[selectedIndex],
    );
  }
}
