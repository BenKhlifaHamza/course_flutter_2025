import 'package:flutter/material.dart';

class TabBarWidget extends StatefulWidget {
  const TabBarWidget({super.key});

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tab Bar"),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.red,
          labelColor: Colors.amber,
          dividerColor: Colors.deepOrange,
          labelStyle: TextStyle(fontSize: 30),
          unselectedLabelStyle: TextStyle(fontSize: 16),
          splashBorderRadius: BorderRadius.circular(20),
          physics: BouncingScrollPhysics(
            decelerationRate: ScrollDecelerationRate.fast,
          ),
          tabs: [
            Tab(icon: Icon(Icons.laptop_chromebook_rounded), text: "Laptop"),
            Tab(icon: Icon(Icons.smartphone_rounded), text: "Smartphone"),
            Tab(icon: Icon(Icons.category_outlined), text: "Others"),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TabBarView(
          controller: _tabController,
          children: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  _tabController.animateTo(1);
                },
                child: Text("Go TO Smartphone"),
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  _tabController.animateTo(2);
                },
                child: Text("Go TO Others"),
              ),
            ),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  _tabController.animateTo(0);
                },
                child: Text("Go TO Laptop"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================

// import 'package:flutter/material.dart';

// class TabBarWidget extends StatefulWidget {
//   const TabBarWidget({super.key});

//   @override
//   State<TabBarWidget> createState() => _TabBarWidgetState();
// }

// class _TabBarWidgetState extends State<TabBarWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       initialIndex: 0,
//       length: 3,
//       child: Scaffold(
//         appBar: AppBar(
//           bottom: TabBar(
//             labelColor: Colors.white,
//             indicatorColor: Colors.amberAccent,
//             unselectedLabelColor: Colors.grey,
//             tabs: [
//               Tab(icon: Icon(Icons.man_outlined), text: 'Man'),
//               Tab(icon: Icon(Icons.woman), text: 'Woman'),
//               Tab(icon: Icon(Icons.child_care), text: 'Kids'),
//             ],
//           ),
//         ),
//         body: TabBarView(
//           viewportFraction: 0.5,
//           children: [
//             Center(child: Text("Men")),
//             Center(child: Text("Women")),
//             Center(child: Text("Kids")),
//           ],
//         ),
//       ),
//     );
//   }
// }
