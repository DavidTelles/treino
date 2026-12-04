import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset('assets/img/tenis.png'),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 90),
                Column(
                  children: [
                    Text(
                      'Lorem Ipsum \nDolor Sit',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Lorem Ipsum Dolor Sit\nTexto aleatorio',
                      style: TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: .center,
              spacing: 30,
              children: [
                Text('\$20', style: TextStyle(fontSize: 40)),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: List.generate(4, (index) {
                        return Icon(
                          Icons.star,
                          color: const Color.fromARGB(255, 70, 70, 70),
                          size: 25,
                        );
                      }),
                    ),
                    SizedBox(
                      width: 130,
                      child: Divider(thickness: 2, color: Colors.black),
                    ),
                    Text('Discount 50%', style: TextStyle(fontSize: 15)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                fixedSize: Size(230, 50),
              ),

              onPressed: () {},
              child: Text('ADD TO CART'),
            ),
            // ElevatedButton.icon(
            //   icon: Icon(Icons.shop),
            //   onPressed: () {},
            //   label: Text('ADD TO CART'),
            // ),
            // OutlinedButton(onPressed: () {}, child: Text('ADD TO CART')),
          ],
        ),
      ),
    );
  }
}
