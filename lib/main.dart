import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(AiNicmaApp());
}

class AiNicmaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI-NICMA',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashScreen(),
    );
  }
}