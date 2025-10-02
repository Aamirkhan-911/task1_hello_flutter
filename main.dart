import 'package:flutter/material.dart';

void main() {
  // Prints a message in the debug console when app starts
  print("Hello, MAD Internship");

  runApp(const MyApp());
}

/// Root widget of the app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter App', // App title
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

/// Home screen of the app
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with your name
      appBar: AppBar(
        title: const Text("Aamir Khan"), // ⭐ Change to your own name
      ),

      // Change background color
      backgroundColor: Colors.lightBlue.shade100,

      body: const Center(
        child: Text(
          "Welcome to Flutter 🚀", // ⭐ Extra Challenge
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}