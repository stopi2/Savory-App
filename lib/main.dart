import 'package:flutter/material.dart';
import 'screens/start_screen.dart';
import 'screens/login.dart'; // Assuming this is where LoginPage is defined

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pixi App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: StartScreen(),
      routes: {
        'screens/login': (context) => LoginPage(),
      },
    );
  }
}
