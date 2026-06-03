import 'package:flutter/material.dart';

Widget listGenerateWidget() {
  List<Map<String, String>> usersList = [
    {"fname": "Hamza", "phone": "55326482", "email": "hamza@gmail.com"},
    {"fname": "Saif", "phone": "55124082", "email": "saif@gmail.com"},
    {"fname": "Ahmad", "phone": "55183974", "email": "ahmad@gmail.com"},
  ];

  return Column(
    children: [
      ...List.generate(
        //Non extensible, Ma tnajamch tamal usersList.add(...), usersList.remove(...)
        growable: false,
        usersList.length,
        (index) => ListTile(
          title: Text(usersList[index]['fname']!),
          subtitle: Text(usersList[index]['email']!),
          trailing: Text(usersList[index]['phone']!),
        ),
      ),
    ],
  );
}
