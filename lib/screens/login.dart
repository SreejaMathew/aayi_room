import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../services/instance_auth.dart';
import 'home.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email ID"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                print(
                  "Firebase apps: ${Firebase.apps.map((a) => a.name).toList()}",
                );

                // Try login but DO NOT block navigation
                try {
                  await InstanceAuth().authService.loginWithEmail(
                    emailController.text.trim(),
                  );
                } catch (e) {
                  print("Login error (ignored): $e");
                }

                // Always go to HomePage
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomePage()),
                );
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
