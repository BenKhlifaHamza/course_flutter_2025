import 'dart:convert';

import 'package:course_flutter_2025/data/static_datat.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class MyFutureBuilder extends StatefulWidget {
  const MyFutureBuilder({super.key});

  @override
  State<MyFutureBuilder> createState() => _MyFutureBuilderState();
}

class _MyFutureBuilderState extends State<MyFutureBuilder> {
  late String usersListUrl;

  @override
  void initState() {
    usersListUrl = "$baseUrl/users";
    super.initState();
  }

  Future<List<Map<String, dynamic>>?> _getUsers() async {
    try {
      Response response = await get(
        Uri.parse(usersListUrl),
        headers: baseHeaders,
      );

      if (response.statusCode == 200) {
        List<dynamic> decodedResponseBody = jsonDecode(response.body);
        return List<Map<String, dynamic>>.from(decodedResponseBody);
      } else {
        debugPrint("HTTP ${response.statusCode}: ${response.body}");
        throw Exception();
      }
    } catch (e) {
      // Rethrow so that FutureBuilder can catch it
      debugPrint("Fetch error: $e");
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {});
        },
        child: Icon(Icons.refresh_sharp, size: 40),
      ),
      body: Center(
        child: FutureBuilder<List<Map<String, dynamic>>?>(
          future: _getUsers(),
          builder: (
            BuildContext context,
            AsyncSnapshot<List<Map<String, dynamic>>?> snapshot,
          ) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text(
                "Error When GetData!",
                style: TextStyle(fontSize: 30),
              );
            } else {
              if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    Map<String, dynamic> userData = snapshot.data![index];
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
                );
              } else {
                return Text(
                  "No Data Found!",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                );
              }
            }
          },
        ),
      ),
    );
  }
}
