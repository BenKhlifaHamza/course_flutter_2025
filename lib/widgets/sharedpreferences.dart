import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget mySharedPreferences() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      ElevatedButton(
        onPressed: _saveInSharedPreferences,
        child: Text("Save In SharedPref"),
      ),
      SizedBox(height: 50, width: double.maxFinite),
      ElevatedButton(
        onPressed: _getFromSharedPreferences,
        child: Text("Get From SharedPref"),
      ),
    ],
  );
}

void _saveInSharedPreferences() async {
  Map<String, dynamic> userDataMap = {
    'username': 'hbenkhlifa',
    'first_name': 'Hamza',
    'last_name': 'Ben Khlifa',
    'age': 27,
    'height': 1.85,
    'is_admin': true,
  };
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  String userDataString = jsonEncode(userDataMap);
  sharedPreferences.setString('user_data', userDataString);
}

void _getFromSharedPreferences() async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  String? userDataString = sharedPreferences.getString('user_data');
  Map<String, dynamic> userDataMap = jsonDecode(userDataString!);
  debugPrint("$userDataMap");
}
