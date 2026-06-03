import 'package:flutter/material.dart';

Widget drawerWidget() {
  return
  Drawer(
    width: 300,
    backgroundColor: Colors.indigo,
    elevation: 20,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: ListView(
        children: [
          // --- Profile Section ---
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                "images/photo-profile-3.PNG",
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),
            title: const Text(
              "Ben Khlifa",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            subtitle: const Text(
              "@hamzabenkhlifa",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            trailing: IconButton(
              onPressed: () => debugPrint("Edit Profile !"),
              icon: const Icon(Icons.edit, color: Colors.white),
            ),
          ),
          const Divider(color: Colors.white54, thickness: 0.5),
          // --- Example Menu Items ---
          ListTile(
            leading: const Icon(Icons.home, color: Colors.white),
            title: const Text("Home", style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.white),
            title: const Text(
              "Settings",
              style: TextStyle(color: Colors.white),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white),
            title: const Text("Logout", style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
        ],
      ),
    ),
  );
}
