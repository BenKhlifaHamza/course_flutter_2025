import 'package:flutter/material.dart';

class NavigationRoutes extends StatelessWidget {
  const NavigationRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Named Home Page",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              SizedBox(height: 20),

              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 20, horizontal: 60),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pushNamed("one");
                },
                child: Text("Push Named P1"),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 20, horizontal: 60),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pushNamed("tow");
                },
                child: Text("Push Named P2"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PageOneNamed extends StatelessWidget {
  const PageOneNamed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Text(
                "Named Page One",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Replace Named P2"),
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed("tow");
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Push Named P2"),
                onPressed: () {
                  Navigator.of(context).pushNamed("tow");
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Remove Until Named Home"),
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil("home", (route) => false);
                },
              ),
              SizedBox(height: 20),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.arrow_back_sharp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PageTowNamed extends StatelessWidget {
  const PageTowNamed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Text(
                "Named Page Tow",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Replace Named P1"),
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed("one");
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Push Named P1"),
                onPressed: () {
                  Navigator.of(context).pushNamed("one");
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Remove Until Named Home"),
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil("home", (route) => false);
                },
              ),
              SizedBox(height: 20),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.arrow_back_sharp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
