import 'dart:convert';

import 'package:course_flutter_2025/data/static_datat.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class MyApi extends StatefulWidget {
  const MyApi({super.key});

  @override
  State<MyApi> createState() => _MyApiState();
}

class _MyApiState extends State<MyApi> {
  late String usersListUrl;
  List<Map<String, dynamic>>? usersList;

  void _getUsers() async {
    try {
      Response response = await get(
        Uri.parse(usersListUrl),
        headers: baseHeaders,
      );

      debugPrint(
        "===============================${response.statusCode}=================================",
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = jsonDecode(response.body);
        setState(() {
          usersList = List<Map<String, dynamic>>.from(jsonResponse);
        });
        debugPrint("$usersList");
      } else {
        debugPrint("Erreur HTTP ${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      debugPrint("Erreur lors du fetch: $e");
    }
  }

  @override
  void initState() {
    usersListUrl = "$baseUrl/users";
    _getUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            usersList = null;
          });
          _getUsers();
        },
        child: Icon(Icons.refresh_sharp, size: 40),
      ),
      body:
          usersList == null
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: usersList!.length,
                itemBuilder: (context, index) {
                  Map<String, dynamic> userData = usersList![index];
                  return Container(
                    height: 100,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment.centerLeft,
                        radius: 4,
                        colors:
                            index.isEven
                                ? [Colors.greenAccent, Colors.indigo]
                                : [Colors.indigo, Colors.greenAccent],
                      ),
                      border: Border.all(
                        color: Colors.black,
                        width: 2,
                        strokeAlign: BorderSide.strokeAlignInside,
                      ),
                    ),
                    child: Text(
                      "${userData['name']}",
                      style: TextStyle(fontSize: 30),
                    ),
                  );
                },
              ),
    );
  }
}
