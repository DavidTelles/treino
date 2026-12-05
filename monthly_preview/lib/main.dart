import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          toolbarHeight: 150,
          title: Text(
            '25 October',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          actions: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.search, size: 30),
            ),
            SizedBox(width: 10),
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: SizedBox(
                height: 60,
                width: 60,
                child: CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/persons/person.png'),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Hi Surf.')
          ],
        ),
      ),
    );
  }
}
