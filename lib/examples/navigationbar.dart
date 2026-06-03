import 'package:course_flutter_2025/examples/homepage.dart';
import 'package:flutter/material.dart';

class MyNavigationBarWidget extends StatefulWidget {
  const MyNavigationBarWidget({super.key});

  @override
  State<MyNavigationBarWidget> createState() => _MyNavigationBarWidgetState();
}

class _MyNavigationBarWidgetState extends State<MyNavigationBarWidget> {
  int selectedIndex = 0;
  List<Widget> widgetsList = [
    HomePageExampleOne(),
    Container(
      height: double.infinity,
      width: double.infinity,
      color: Colors.amber,
    ),
    Container(
      height: double.infinity,
      width: double.infinity,
      color: Colors.blue,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        iconSize: 35,
        backgroundColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: _CustomBottomNavigationBarItem(
              icon: Icons.home_outlined,
              isSelected: selectedIndex == 0,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _CustomBottomNavigationBarItem(
              icon: Icons.shopping_bag_outlined,
              isSelected: selectedIndex == 1,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _CustomBottomNavigationBarItem(
              icon: Icons.person_2_outlined,
              isSelected: selectedIndex == 2,
            ),
            label: '',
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

class _CustomBottomNavigationBarItem extends StatelessWidget {
  final bool isSelected;
  final IconData icon;
  const _CustomBottomNavigationBarItem({
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: isSelected ? Colors.black : Colors.black54),
        Visibility(
          visible: isSelected,
          child: Icon(
            Icons.brightness_1_sharp,
            size: 10,
            color: Colors.deepOrangeAccent,
          ),
        ),
      ],
    );
  }
}
