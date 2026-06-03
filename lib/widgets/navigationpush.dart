import 'package:flutter/material.dart';

class NavigationPush extends StatelessWidget {
  const NavigationPush({super.key});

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
                "Home Page",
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
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PageOne();
                      },
                    ),
                  );
                },
                child: Text("Push P1"),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 20, horizontal: 60),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PageTow();
                      },
                    ),
                  );
                },
                child: Text("Push P2"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PageOne extends StatelessWidget {
  const PageOne({super.key});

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
                "Page One",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Replace P2"),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PageTow();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Push P2"),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PageTow();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Remove Until Home"),
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return NavigationPush();
                      },
                    ),
                    (route) => false,
                  );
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

class PageTow extends StatelessWidget {
  const PageTow({super.key});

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
                "Page Tow",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Replace P1"),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PageOne();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Push P1"),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PageOne();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              MaterialButton(
                color: Colors.pinkAccent,
                textColor: Colors.white,
                child: Text("Remove Until Home"),
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return NavigationPush();
                      },
                    ),
                    (route) => false,
                  );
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
