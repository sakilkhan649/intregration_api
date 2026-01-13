import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../ controllers/home_controller.dart';


class HomeScreen extends StatelessWidget {
  final homeController = Get.put(HomeController());  // GetController ইনজেক্ট করা

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            homeController.logout();
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}
