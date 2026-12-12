import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text('Home'),
              ElevatedButton.icon(onPressed: () {
                Navigator.pushReplacementNamed(context, '/');
              }, label: Icon(Icons.arrow_back))
            ],
          ),
        ),
      ),
    );
  }
}