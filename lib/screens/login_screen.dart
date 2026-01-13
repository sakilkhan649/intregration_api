import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../ controllers/home_controller.dart';

class LoginScreen extends StatelessWidget {
  final homeController = Get.put(HomeController()); // GetController ইনজেক্ট করা
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                homeController.login(
                  usernameController.text,
                  passwordController.text,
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
