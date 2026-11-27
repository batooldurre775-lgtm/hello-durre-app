import 'package:flutter/material.dart';

String greetingFor(int hour) {
  if (hour < 12) {
    return 'Good Morning';
  } else if (hour < 17) {
    return 'Good Afternoon';
  } else {
    return 'Good Evening';
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    int hour = DateTime.now().hour;
    String greeting = greetingFor(hour);
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Week 1: Hello Flutter'),
        ),
        body: Center(
          child: Text('Hello, Durre Batool - $greeting!',
              style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}