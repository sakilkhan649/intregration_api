import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inregration_api/screens/home_screen.dart';
import 'package:inregration_api/screens/login_screen.dart';
import 'helpers/shared_preferences_helper.dart';

void main() async {
  // অ্যাপ শুরুর আগে সিঙ্ক্রোনাস কাজ
  WidgetsFlutterBinding.ensureInitialized();
  bool isLoggedIn = await SharedPreferencesHelper.isLoggedIn(); // টোকেন চেক

  runApp(MyApp(isLoggedIn: isLoggedIn)); // টোকেন চেক করে অ্যাপ শুরু
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  MyApp({required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: isLoggedIn
          ? HomeScreen()
          : LoginScreen(), // টোকেন চেক করে পেজ রিডিরেক্ট
    );
  }
}
