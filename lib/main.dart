import 'package:bazooka_app_redesign/core/theme/app_theme.dart';
import 'package:bazooka_app_redesign/views/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.white,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      home: LoginScreen()
    );
  }
}
