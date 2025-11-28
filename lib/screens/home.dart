import 'package:flutter/material.dart';
import 'members.dart';
import 'reminders.dart';
import '../services/instance_auth.dart';
import 'login.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Family Room"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await InstanceAuth().authService.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Center(child: Text("Welcome to Family Room")),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(child: Text("Menu")),
            ListTile(
              title: Text("Members"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MembersPage()),
                );
              },
            ),
            ListTile(
              title: Text("Reminders"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RemindersPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
