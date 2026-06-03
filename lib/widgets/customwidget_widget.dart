import 'package:flutter/material.dart';

class CustomWidget extends StatefulWidget {
  const CustomWidget({super.key});

  @override
  State<CustomWidget> createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  GlobalKey _dKey1 = GlobalKey();
  GlobalKey _dKey2 = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Dismissible(
          key: _dKey1,
          child: CustomListTile(
            name: "Hamza",
            email: "hamza@gmail.com",
            date: "06/06/98",
          ),
        ),
        Dismissible(
          key: _dKey2,
          background: ColoredBox(color: Colors.green),
          confirmDismiss: (direction) async {
            debugPrint('$direction');
            return direction == DismissDirection.endToStart ? true : false;
          },
          movementDuration: Duration(seconds: 3),
          secondaryBackground: ColoredBox(color: Colors.red),
          child: CustomListTile(
            name: "Hamza",
            email: "hamza@gmail.com",
            date: "06/06/98",
          ),
        ),
      ],
    );
  }
}

class CustomListTile extends StatelessWidget {
  final String name;
  final String email;
  final String date;
  const CustomListTile({
    super.key,
    required this.name,
    required this.email,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
        isThreeLine: true,
        title: Text(name),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.indigo,
          fontSize: 18,
        ),
        subtitle: Text(email),
        subtitleTextStyle: TextStyle(color: Colors.black54, fontSize: 14),
        trailing: Text(date),
        leadingAndTrailingTextStyle: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
