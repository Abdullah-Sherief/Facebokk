import 'package:assiginments_flutter/screens/home.dart';
import 'package:assiginments_flutter/screens/login.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "login",
      routes: {
        "login":(context)=>Login(),
        "home":(context)=>Home_screen()
      },
    );
  }
}