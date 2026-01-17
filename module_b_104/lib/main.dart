import 'package:flutter/material.dart';
import 'package:module_b_104/Screen/Loading_Screen.dart';
import 'package:module_b_104/Screen/Login_Screen.dart';

void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:LoadingScreen(),
    );
  }
}
